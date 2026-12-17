import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Effects

Item {
    id: input

    signal accepted

    property string placeholder: ""
    property alias input: textField
    property bool isPassword: false
    property bool splitBorderRadius: false
    property alias text: textField.text
    property string icon: ""
    property bool enabled: true

    width: Config.passwordInputWidth * Config.generalScale
    height: Config.passwordInputHeight * Config.generalScale

    TextField {
        id: textField
        anchors.fill: parent
        // Password text is hidden; animated dots are drawn on top (see dotsClip)
        color: input.isPassword ? "transparent" : Config.passwordInputContentColor
        selectionColor: input.isPassword ? "transparent" : palette.highlight
        enabled: input.enabled
        echoMode: input.isPassword ? TextInput.Password : TextInput.Normal
        passwordCharacter: Config.passwordInputMaskedCharacter
        activeFocusOnTab: true
        selectByMouse: true
        verticalAlignment: TextField.AlignVCenter
        font.family: Config.passwordInputFontFamily
        font.pixelSize: Math.max(8, Config.passwordInputFontSize * Config.generalScale)
        background: Rectangle {
            anchors.fill: parent
            color: Config.passwordInputBackgroundColor
            opacity: Config.passwordInputBackgroundOpacity
            topLeftRadius: Config.passwordInputBorderRadiusLeft * Config.generalScale
            bottomLeftRadius: Config.passwordInputBorderRadiusLeft * Config.generalScale
            topRightRadius: input.splitBorderRadius ? Config.passwordInputBorderRadiusRight * Config.generalScale : Config.passwordInputBorderRadiusLeft * Config.generalScale
            bottomRightRadius: input.splitBorderRadius ? Config.passwordInputBorderRadiusRight * Config.generalScale : Config.passwordInputBorderRadiusLeft * Config.generalScale
        }
        leftPadding: placeholderLabel.x
        rightPadding: 10
        onAccepted: input.accepted()

        cursorDelegate: Rectangle {
            width: Math.max(1, 1.5 * Config.generalScale)
            radius: width / 2
            color: Config.passwordInputContentColor
        }

        TextMetrics {
            id: charMetrics
            font: textField.font
            text: Config.passwordInputMaskedCharacter
        }

        // Animated password dots: each new character pops in with a springy scale
        Item {
            id: dotsClip
            visible: input.isPassword
            x: textField.leftPadding
            width: textField.width - textField.leftPadding - textField.rightPadding
            height: parent.height
            clip: true

            Row {
                id: dotsRow
                readonly property real cell: Math.max(1, charMetrics.advanceWidth)
                // keep the newest dot in view for long passwords
                x: -Math.max(0, width - dotsClip.width)
                height: parent.height
                spacing: 0

                Repeater {
                    model: input.isPassword ? textField.text.length : 0

                    delegate: Item {
                        id: dotCell
                        width: dotsRow.cell
                        height: dotsRow.height

                        Rectangle {
                            id: dot
                            readonly property real d: Math.max(4, textField.font.pixelSize * 0.55)
                            width: d
                            height: d
                            radius: d / 2
                            anchors.centerIn: parent
                            color: Config.passwordInputContentColor
                            scale: Config.enableAnimations ? 0 : 1
                            opacity: Config.enableAnimations ? 0 : 1

                            Component.onCompleted: {
                                if (Config.enableAnimations)
                                    popIn.start();
                            }

                            ParallelAnimation {
                                id: popIn
                                NumberAnimation {
                                    target: dot
                                    property: "scale"
                                    from: 0
                                    to: 1
                                    duration: 280
                                    easing.type: Easing.OutBack
                                    easing.overshoot: 2.2
                                }
                                NumberAnimation {
                                    target: dot
                                    property: "opacity"
                                    from: 0
                                    to: 1
                                    duration: 140
                                    easing.type: Easing.OutQuad
                                }
                            }
                        }
                    }
                }
            }
        }

        Rectangle {
            anchors.fill: parent
            border.width: (Config.passwordInputBorderSize + (textField.activeFocus ? 1 : 0)) * Config.generalScale
            border.color: textField.activeFocus ? Config.passwordInputContentColor : Config.passwordInputBorderColor
            color: "transparent"

            Behavior on border.color {
                enabled: Config.enableAnimations
                ColorAnimation {
                    duration: 200
                }
            }
            topLeftRadius: Config.passwordInputBorderRadiusLeft * Config.generalScale
            bottomLeftRadius: Config.passwordInputBorderRadiusLeft * Config.generalScale
            topRightRadius: input.splitBorderRadius ? Config.passwordInputBorderRadiusRight * Config.generalScale : Config.passwordInputBorderRadiusLeft * Config.generalScale
            bottomRightRadius: input.splitBorderRadius ? Config.passwordInputBorderRadiusRight * Config.generalScale : Config.passwordInputBorderRadiusLeft * Config.generalScale
        }

        Row {
            anchors.fill: parent
            spacing: 0
            leftPadding: Config.passwordInputDisplayIcon ? 2 : 10

            Rectangle {
                id: iconContainer
                color: "transparent"
                visible: Config.passwordInputDisplayIcon
                height: parent.height
                width: height

                Image {
                    id: icon
                    source: input.icon
                    anchors.centerIn: parent
                    width: Math.max(1, Config.passwordInputIconSize * Config.generalScale)
                    height: width
                    sourceSize: Qt.size(width, height)
                    fillMode: Image.PreserveAspectFit
                    opacity: input.enabled ? 1.0 : 0.3
                    Behavior on opacity {
                        enabled: Config.enableAnimations
                        NumberAnimation {
                            duration: 250
                        }
                    }

                    MultiEffect {
                        source: parent
                        anchors.fill: parent
                        colorization: 1
                        colorizationColor: textField.color
                    }
                }
            }

            Text {
                id: placeholderLabel
                anchors {
                    verticalCenter: parent.verticalCenter
                }
                padding: 0
                visible: textField.text.length === 0 && (!textField.preeditText || textField.preeditText.length === 0)
                text: input.placeholder
                color: textField.color
                font.pixelSize: Math.max(8, textField.font.pixelSize || 12)
                font.family: textField.font.family || "sans-serif"
                horizontalAlignment: Text.AlignLeft
                verticalAlignment: textField.verticalAlignment
                font.italic: true
            }
        }
    }
}
