import QtQuick
import Quickshell.Bluetooth
import Quickshell.Services.UPower
import qs.services

// Vertical pill on the left: read-only system status
GlassRect {
    id: root

    readonly property string batteryIcon: {
        const dev = UPower.displayDevice;
        if (!dev.isLaptopBattery)
            return "power";
        if (!UPower.onBattery)
            return "battery_charging_full";
        const lvl = Math.round(dev.percentage * 6);
        return lvl >= 6 ? "battery_full" : `battery_${lvl}_bar`;
    }

    radius: width / 2

    Column {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        anchors.topMargin: 36
        spacing: 46

        GlassIcon {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "lock"
            size: 46
        }

        Repeater {
            model: [
                {
                    icon: Nmcli.isConnected ? "wifi" : "wifi_off"
                },
                {
                    icon: Bluetooth.defaultAdapter?.enabled ? "bluetooth" : "bluetooth_disabled"
                },
                {
                    icon: Audio.muted ? "volume_off" : Audio.volume > 0.5 ? "volume_up" : "volume_down"
                },
                {
                    icon: root.batteryIcon,
                    label: UPower.displayDevice.isLaptopBattery ? Math.round(UPower.displayDevice.percentage * 100) + "%" : ""
                },
                {
                    icon: Notifs.list.length > 0 ? "notifications_unread" : "notifications",
                    label: Notifs.list.length > 0 ? String(Notifs.list.length) : ""
                }
            ]

            Rectangle {
                id: bubble

                required property var modelData

                anchors.horizontalCenter: parent.horizontalCenter
                width: 66
                height: 66
                radius: 33
                color: Glass.dark

                GlassIcon {
                    anchors.centerIn: parent
                    anchors.verticalCenterOffset: bubble.modelData.label ? -7 : 0
                    text: bubble.modelData.icon
                    color: "white"
                    size: 32
                    fill: 1
                }

                GlassText {
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: 7
                    visible: !!bubble.modelData.label
                    text: bubble.modelData.label ?? ""
                    color: "white"
                    size: 11
                    weight: Font.DemiBold
                }
            }
        }
    }
}
