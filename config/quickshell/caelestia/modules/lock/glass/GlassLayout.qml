pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Widgets
import qs.components.images
import qs.services
import qs.utils

// Glass lock screen, laid out on a 1920x1080 design canvas and scaled to fit
Item {
    id: root

    required property var lock

    readonly property string greeting: {
        const h = Time.hours;
        if (h < 5)
            return "おやすみ";
        if (h < 11)
            return "おはよう";
        if (h < 18)
            return "こんにちは";
        return "こんばんは";
    }

    width: 1920
    height: 1080

    StatusPill {
        id: statusPill

        x: 82
        y: 115
        width: 132
        height: 740
    }

    // Main panel
    ClippingRectangle {
        id: panel

        x: 290
        y: 115
        width: 1525
        height: 735
        radius: 56
        color: Glass.glass
        border.width: 2
        border.color: Glass.glassBorder

        // Without a character cutout: sharp wallpaper inside, washed out towards the edges
        CachingImage {
            anchors.fill: parent
            path: Wallpapers.current
            visible: !character.ready
        }

        Rectangle {
            anchors.fill: parent
            color: Qt.alpha(Glass.base, 0.45)
            visible: character.ready
        }

        Rectangle {
            anchors.fill: parent
            visible: !character.ready
            gradient: Gradient {
                orientation: Gradient.Horizontal

                GradientStop {
                    position: 0
                    color: Qt.alpha(Glass.base, 0.62)
                }
                GradientStop {
                    position: 0.3
                    color: Qt.alpha(Glass.base, 0.4)
                }
                GradientStop {
                    position: 0.42
                    color: Qt.alpha(Glass.base, 0)
                }
                GradientStop {
                    position: 0.6
                    color: Qt.alpha(Glass.base, 0)
                }
                GradientStop {
                    position: 0.74
                    color: Qt.alpha(Glass.base, 0.4)
                }
                GradientStop {
                    position: 1
                    color: Qt.alpha(Glass.base, 0.62)
                }
            }
        }

        // Clock, colon blinks every second
        Row {
            id: clock

            x: 108
            y: 52

            ClockText {
                text: Time.hourStr
            }

            ClockText {
                text: ":"
                opacity: Time.seconds % 2 === 0 ? 1 : 0.25

                Behavior on opacity {
                    NumberAnimation {
                        duration: 300
                        easing.type: Easing.InOutSine
                    }
                }
            }

            ClockText {
                id: minutes

                text: Time.minuteStr
            }

            Text {
                anchors.baseline: minutes.baseline
                leftPadding: 8
                text: Time.amPmStr
                visible: !!text
                color: Glass.ink
                font.family: Glass.displayFont
                font.pixelSize: 24
                font.weight: Font.Bold
            }
        }

        Text {
            id: dateText

            x: 112
            y: 140
            text: Time.format("dddd dd/MM")
            color: Glass.ink
            renderType: Text.QtRendering
            font.family: Glass.displayFont
            font.pixelSize: 22
            font.weight: Font.Medium
        }

        WeekCalendar {
            id: calendar

            x: 58
            y: 236
            width: 302
            height: 300
        }

        PasswordPill {
            id: password

            x: 64
            y: 568
            width: 288
            height: 50
            lock: root.lock
        }

        // Media controls
        Row {
            id: mediaRow

            x: 84
            y: 650
            spacing: 22

            Repeater {
                model: [
                    {
                        icon: "skip_previous",
                        run: () => Players.active?.previous()
                    },
                    {
                        icon: Players.active?.isPlaying ? "pause" : "play_arrow",
                        run: () => Players.active?.togglePlaying()
                    },
                    {
                        icon: "skip_next",
                        run: () => Players.active?.next()
                    }
                ]

                Rectangle {
                    id: mediaBtn

                    required property var modelData

                    width: 68
                    height: 68
                    radius: 34
                    color: Glass.dark
                    opacity: Players.active ? 1 : 0.55
                    scale: mediaMouse.pressed ? 0.9 : mediaMouse.containsMouse ? 1.07 : 1

                    Behavior on scale {
                        NumberAnimation {
                            duration: 150
                        }
                    }

                    GlassIcon {
                        anchors.centerIn: parent
                        text: mediaBtn.modelData.icon
                        color: "white"
                        size: 36
                        fill: 1
                    }

                    MouseArea {
                        id: mediaMouse

                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: mediaBtn.modelData.run()
                    }
                }
            }
        }

        // Profile
        Rectangle {
            id: lockBadge

            x: 1215
            y: 52
            width: 46
            height: 46
            radius: 23
            color: Glass.pill
            border.width: 1
            border.color: Glass.glassBorder

            GlassIcon {
                anchors.centerIn: parent
                text: "lock"
                size: 22
                fill: 1
            }
        }

        Rectangle {
            id: namePill

            x: 1290
            y: 48
            width: 190
            height: 58
            radius: 29
            color: Glass.pill
            border.width: 1
            border.color: Glass.glassBorder

            GlassText {
                anchors.verticalCenter: parent.verticalCenter
                x: 30
                text: `${Quickshell.env("USER")}.`
                size: 19
                weight: Font.DemiBold
            }
        }

        ClippingRectangle {
            id: avatar

            anchors.verticalCenter: namePill.verticalCenter
            x: namePill.x + namePill.width - 52
            width: 80
            height: 80
            radius: 40
            color: Glass.pill
            border.width: 3
            border.color: Glass.pastelBlue

            CachingImage {
                anchors.fill: parent
                path: `${Paths.home}/.face`
            }
        }

        Text {
            id: greeting

            anchors.right: parent.right
            anchors.rightMargin: 95
            y: 196
            text: `${root.greeting}，先生。`
            color: Glass.ink
            renderType: Text.QtRendering
            font.family: Glass.jpFont
            font.pixelSize: 28
            font.weight: Font.Medium
        }

        Gallery {
            id: gallery

            x: 1095
            y: 248
            width: 365
            height: 360
        }

        InfoBar {
            id: infoBar

            x: 965
            y: 628
            width: 520
            height: 96
        }
    }

    // Character cutout, pops out above the panel's top edge (clipped at its bottom edge)
    Item {
        x: panel.x
        width: panel.width
        height: panel.y + panel.height
        clip: true

        Image {
            id: character

            readonly property bool ready: status === Image.Ready

            anchors.horizontalCenter: parent.horizontalCenter
            anchors.horizontalCenterOffset: -100
            anchors.bottom: parent.bottom
            anchors.bottomMargin: -14
            height: panel.height + 94
            width: 600
            sourceSize.height: 1600

            source: `file://${Paths.home}/.config/caelestia/lock-character.png`
            asynchronous: true
            cache: false
            fillMode: Image.PreserveAspectFit
            smooth: true
            visible: ready

            // Gentle idle float
            transform: Translate {
                SequentialAnimation on y {
                    loops: Animation.Infinite

                    NumberAnimation {
                        to: -12
                        duration: 2600
                        easing.type: Easing.InOutSine
                    }
                    NumberAnimation {
                        to: 0
                        duration: 2600
                        easing.type: Easing.InOutSine
                    }
                }
            }
        }
    }

    PowerDock {
        id: dock

        anchors.horizontalCenter: parent.horizontalCenter
        y: 915
        height: 110
    }

    // Staggered entrance
    ParallelAnimation {
        id: intro

        running: true

        Enter {
            item: statusPill
            prop: "x"
            from: -150
            to: 82
        }
        Enter {
            item: clock
            delay: 150
            from: 12
            to: 52
        }
        Enter {
            item: dateText
            delay: 220
            from: 110
            to: 140
        }
        Enter {
            item: calendar
            delay: 300
            from: 296
            to: 236
        }
        Enter {
            item: password
            delay: 380
            from: 618
            to: 568
        }
        Enter {
            item: mediaRow
            delay: 450
            from: 700
            to: 650
        }
        Enter {
            item: character
            delay: 250
            prop: "anchors.bottomMargin"
            from: -254
            to: -14
            duration: 900
        }
        Enter {
            item: lockBadge
            delay: 300
            prop: "x"
            from: 1275
            to: 1215
        }
        Enter {
            item: namePill
            delay: 380
            prop: "x"
            from: 1350
            to: 1290
        }
        Enter {
            item: avatar
            delay: 520
            prop: "scale"
            from: 0
            to: 1
        }
        Enter {
            item: greeting
            delay: 450
            prop: "scale"
            from: 0.85
            to: 1
        }
        Enter {
            item: gallery
            delay: 520
            from: 308
            to: 248
        }
        Enter {
            item: infoBar
            delay: 600
            from: 688
            to: 628
        }
        Enter {
            item: dock
            delay: 650
            from: 1000
            to: 915
        }
    }

    // Unlock: every section flies out its own way
    function leave(): void {
        intro.stop();
        outro.start();
    }

    ParallelAnimation {
        id: outro

        Leave {
            item: statusPill
            prop: "x"
            to: -220
        }
        Leave {
            item: clock
            prop: "y"
            to: -140
        }
        Leave {
            item: dateText
            delay: 30
            prop: "y"
            to: -100
        }
        Leave {
            item: calendar
            delay: 40
            prop: "x"
            to: -380
        }
        Leave {
            item: password
            delay: 70
            prop: "x"
            to: -380
        }
        Leave {
            item: mediaRow
            delay: 90
            prop: "y"
            to: 800
        }
        Leave {
            item: character
            delay: 60
            prop: "anchors.bottomMargin"
            to: 700
            duration: 420
        }
        Leave {
            item: lockBadge
            prop: "x"
            to: 1700
        }
        Leave {
            item: namePill
            delay: 30
            prop: "x"
            to: 1700
        }
        Leave {
            item: avatar
            prop: "scale"
            to: 0
        }
        Leave {
            item: greeting
            delay: 40
            prop: "scale"
            to: 0.5
        }
        Leave {
            item: gallery
            delay: 60
            prop: "x"
            to: 1700
        }
        Leave {
            item: infoBar
            delay: 90
            prop: "y"
            to: 900
        }
        Leave {
            item: dock
            delay: 50
            prop: "y"
            to: 1250
        }
    }

    component Leave: SequentialAnimation {
        id: leave

        required property Item item
        property int delay
        property string prop: "y"
        property real to
        property int duration: 340

        PauseAnimation {
            duration: leave.delay
        }
        ParallelAnimation {
            NumberAnimation {
                target: leave.item
                property: leave.prop
                to: leave.to
                duration: leave.duration
                easing.type: Easing.InBack
                easing.overshoot: 1.4
            }
            NumberAnimation {
                target: leave.item
                property: "opacity"
                to: 0
                duration: leave.duration
                easing.type: Easing.InCubic
            }
        }
    }

    component Enter: SequentialAnimation {
        id: enter

        required property Item item
        property int delay
        property string prop: "y"
        property real from
        property real to
        property int duration: 650

        PropertyAction {
            target: enter.item
            property: "opacity"
            value: 0
        }
        PauseAnimation {
            duration: enter.delay
        }
        ParallelAnimation {
            NumberAnimation {
                target: enter.item
                property: "opacity"
                to: 1
                duration: 400
                easing.type: Easing.OutCubic
            }
            NumberAnimation {
                target: enter.item
                property: enter.prop
                from: enter.from
                to: enter.to
                duration: enter.duration
                easing.type: Easing.OutBack
                easing.overshoot: 1.2
            }
        }
    }

    component ClockText: Text {
        color: Glass.ink
        renderType: Text.QtRendering
        font.family: Glass.displayFont
        font.pixelSize: 78
        font.weight: Font.Black
    }
}
