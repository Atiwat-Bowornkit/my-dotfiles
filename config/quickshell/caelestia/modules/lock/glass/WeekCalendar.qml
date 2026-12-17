pragma ComponentBehavior: Bound

import QtQuick
import qs.services

GlassRect {
    id: root

    readonly property date today: Time.date
    readonly property var week: {
        const start = new Date(today.getFullYear(), today.getMonth(), today.getDate() - today.getDay());
        const days = [];
        for (let i = 0; i < 7; i++)
            days.push(new Date(start.getFullYear(), start.getMonth(), start.getDate() + i));
        return days;
    }
    readonly property int dayOfYear: Math.floor((new Date(today.getFullYear(), today.getMonth(), today.getDate()) - new Date(today.getFullYear(), 0, 1)) / 86400000) + 1

    radius: 34
    color: Glass.card

    // Tabs row
    Rectangle {
        id: tabs

        x: 22
        y: 22
        width: root.width - 44
        height: 36
        radius: 10
        color: Qt.rgba(1, 1, 1, 0.12)

        Rectangle {
            x: 4
            y: 4
            width: 98
            height: parent.height - 8
            radius: 8
            color: "white"

            GlassText {
                anchors.centerIn: parent
                text: qsTr("Weekly")
                color: Glass.base
                size: 13
            }
        }

        GlassText {
            x: 128
            anchors.verticalCenter: parent.verticalCenter
            text: Time.format("yyyy")
            color: Qt.rgba(1, 1, 1, 0.7)
            size: 13
        }

        GlassIcon {
            anchors.right: parent.right
            anchors.rightMargin: 10
            anchors.verticalCenter: parent.verticalCenter
            text: "calendar_month"
            color: Qt.rgba(1, 1, 1, 0.75)
            size: 18
        }
    }

    GlassText {
        x: 24
        y: 88
        text: Time.format("MMMM")
        color: "white"
        size: 48
        weight: Font.Light
    }

    GlassText {
        anchors.right: parent.right
        anchors.rightMargin: 24
        y: 88
        text: Time.format("d")
        color: "white"
        size: 48
        weight: Font.Light
    }

    Row {
        x: 20
        y: 166
        spacing: (root.width - 40 - 7 * 32) / 6

        Repeater {
            model: root.week

            Column {
                id: day

                required property date modelData
                readonly property bool isToday: modelData.getDate() === root.today.getDate() && modelData.getMonth() === root.today.getMonth()

                width: 32
                spacing: 6

                GlassText {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: Qt.formatDate(day.modelData, "ddd").charAt(0)
                    color: Qt.rgba(1, 1, 1, 0.6)
                    size: 11
                }

                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: 30
                    height: 30
                    radius: 8
                    color: day.isToday ? "white" : "transparent"

                    GlassText {
                        anchors.centerIn: parent
                        text: day.modelData.getDate()
                        color: day.isToday ? Glass.base : "white"
                        size: 15
                        weight: day.isToday ? Font.DemiBold : Font.Normal
                    }
                }

                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: 3
                    height: 3
                    radius: 2
                    color: Qt.rgba(1, 1, 1, 0.6)
                    visible: !day.isToday
                }
            }
        }
    }

    // Footer
    Item {
        x: 22
        width: root.width - 44
        height: 30
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 18

        Row {
            anchors.verticalCenter: parent.verticalCenter
            spacing: 6

            GlassIcon {
                anchors.verticalCenter: parent.verticalCenter
                text: "today"
                color: Qt.rgba(1, 1, 1, 0.7)
                size: 15
            }

            GlassText {
                anchors.verticalCenter: parent.verticalCenter
                text: qsTr("Day %1").arg(root.dayOfYear)
                color: Qt.rgba(1, 1, 1, 0.7)
                size: 11
            }
        }

        Rectangle {
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            width: weekLabel.implicitWidth + 24
            height: 28
            radius: 8
            color: Qt.rgba(1, 1, 1, 0.12)

            GlassText {
                id: weekLabel

                anchors.centerIn: parent
                text: qsTr("Week %1").arg(Math.ceil((root.dayOfYear + new Date(root.today.getFullYear(), 0, 1).getDay()) / 7))
                color: "white"
                size: 11
            }
        }
    }
}
