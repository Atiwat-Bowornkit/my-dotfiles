import QtQuick
import qs.services

// Dark bar: now playing + month progress
Rectangle {
    id: root

    readonly property int day: Time.date.getDate()
    readonly property int daysInMonth: new Date(Time.date.getFullYear(), Time.date.getMonth() + 1, 0).getDate()
    readonly property real progress: day / daysInMonth

    radius: height / 2
    color: Glass.glassStrong
    border.width: 1
    border.color: Glass.glassBorder

    GlassIcon {
        id: noteIcon

        x: 26
        anchors.verticalCenter: parent.verticalCenter
        text: Players.active?.isPlaying ? "graphic_eq" : "music_note"
        color: Glass.pastelBlue
        size: 34
        fill: 1

        // Pulse while music is playing
        SequentialAnimation on scale {
            running: Players.active?.isPlaying ?? false
            loops: Animation.Infinite
            onRunningChanged: if (!running)
                noteIcon.scale = 1

            NumberAnimation {
                to: 1.18
                duration: 450
                easing.type: Easing.OutQuad
            }
            NumberAnimation {
                to: 1
                duration: 450
                easing.type: Easing.InQuad
            }
        }
    }

    Column {
        anchors.left: noteIcon.right
        anchors.leftMargin: 14
        anchors.right: divider.left
        anchors.rightMargin: 16
        anchors.verticalCenter: parent.verticalCenter
        spacing: 0

        GlassText {
            text: Players.active?.isPlaying ? qsTr("NOW PLAYING") : qsTr("MUSIC")
            color: Qt.rgba(1, 1, 1, 0.55)
            size: 15
        }

        GlassText {
            width: parent.width
            elide: Text.ElideRight
            text: (Players.active?.trackTitle || qsTr("Nothing playing")) + (Players.active?.trackArtist ? "  ·  " + Players.active.trackArtist : "")
            color: "white"
            size: 15
            weight: Font.Medium
        }
    }

    Rectangle {
        id: divider

        anchors.verticalCenter: parent.verticalCenter
        x: parent.width * 0.54
        width: 1
        height: parent.height * 0.55
        color: Qt.rgba(1, 1, 1, 0.18)
    }

    Item {
        anchors.left: divider.right
        anchors.leftMargin: 16
        anchors.right: parent.right
        anchors.rightMargin: 34
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.topMargin: 20
        anchors.bottomMargin: 18

        GlassText {
            text: qsTr("DAYS")
            color: Qt.rgba(1, 1, 1, 0.55)
            size: 15
        }

        GlassText {
            y: 22
            text: `${root.day}/${root.daysInMonth}`
            color: "white"
            size: 14
        }

        GlassText {
            anchors.right: parent.right
            y: 22
            text: Math.round(root.progress * 100) + "%"
            color: Qt.rgba(1, 1, 1, 0.55)
            size: 13
        }

        Rectangle {
            anchors.bottom: parent.bottom
            width: parent.width
            height: 5
            radius: 3
            color: Qt.rgba(1, 1, 1, 0.12)

            Rectangle {
                width: parent.width * root.progress
                height: parent.height
                radius: 3
                color: Glass.pastelBlue
            }
        }
    }
}
