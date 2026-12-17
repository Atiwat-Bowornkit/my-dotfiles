pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Caelestia.Config

// Bottom dock with power actions. Each needs two clicks (click, then confirm within 3s).
GlassRect {
    id: root

    property string armed

    radius: height / 2
    implicitWidth: row.implicitWidth + 110

    Timer {
        id: disarm

        interval: 3000
        onTriggered: root.armed = ""
    }

    Row {
        id: row

        anchors.centerIn: parent
        spacing: 56

        Repeater {
            model: [
                {
                    id: "suspend",
                    icon: "bedtime",
                    label: qsTr("Sleep"),
                    tint: Glass.softSlate,
                    command: ["systemctl", "suspend"]
                },
                {
                    id: "reboot",
                    icon: "restart_alt",
                    label: qsTr("Restart"),
                    tint: Glass.brightBlue,
                    command: GlobalConfig.session.commands.reboot
                },
                {
                    id: "shutdown",
                    icon: "power_settings_new",
                    label: qsTr("Shut down"),
                    tint: "#ff4f6d",
                    command: GlobalConfig.session.commands.shutdown
                }
            ]

            Item {
                id: action

                required property var modelData
                readonly property bool isArmed: root.armed === modelData.id

                width: 60
                height: 60

                Rectangle {
                    anchors.fill: parent
                    radius: 16
                    color: action.isArmed ? "#b3261e" : action.modelData.tint
                    scale: mouse.pressed ? 0.9 : mouse.containsMouse ? 1.1 : 1

                    Behavior on scale {
                        NumberAnimation {
                            duration: 160
                            easing.type: Easing.OutBack
                        }
                    }
                    Behavior on color {
                        ColorAnimation {
                            duration: 160
                        }
                    }

                    GlassIcon {
                        anchors.centerIn: parent
                        text: action.isArmed ? "check" : action.modelData.icon
                        color: "white"
                        size: 34
                        fill: 1
                    }
                }

                GlassText {
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: parent.bottom
                    anchors.topMargin: 6
                    text: action.isArmed ? qsTr("Click again") : action.modelData.label
                    size: 12
                    weight: Font.Medium
                    opacity: action.isArmed || mouse.containsMouse ? 1 : 0

                    Behavior on opacity {
                        NumberAnimation {
                            duration: 150
                        }
                    }
                }

                MouseArea {
                    id: mouse

                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: {
                        if (action.isArmed) {
                            root.armed = "";
                            Quickshell.execDetached(action.modelData.command);
                        } else {
                            root.armed = action.modelData.id;
                            disarm.restart();
                        }
                    }
                }
            }
        }
    }
}
