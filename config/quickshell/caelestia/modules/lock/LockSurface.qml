pragma ComponentBehavior: Bound

import "glass"
import QtQuick
import QtQuick.Effects
import Quickshell.Wayland
import Caelestia.Config
import qs.components
import qs.components.images
import qs.services

WlSessionLockSurface {
    id: root

    required property WlSessionLock lock
    required property Pam pam

    readonly property alias unlocking: unlockAnim.running

    contentItem.Config.screen: screen.name
    contentItem.Tokens.screen: screen.name

    color: "transparent"

    Connections {
        function onUnlock(): void {
            unlockAnim.start();
        }

        target: root.lock
    }

    SequentialAnimation {
        id: unlockAnim

        ScriptAction {
            script: layout.leave()
        }
        PauseAnimation {
            duration: 380
        }
        ParallelAnimation {
            NumberAnimation {
                target: layout
                property: "opacity"
                to: 0
                duration: 200
                easing.type: Easing.InCubic
            }
            NumberAnimation {
                target: layout
                property: "zoom"
                to: 0.94
                duration: 250
                easing.type: Easing.InCubic
            }
            NumberAnimation {
                target: background
                property: "opacity"
                to: 0
                duration: 350
                easing.type: Easing.InOutCubic
            }
        }
        PropertyAction {
            target: root.lock
            property: "locked"
            value: false
        }
    }

    ParallelAnimation {
        running: true

        NumberAnimation {
            target: background
            property: "opacity"
            to: 1
            duration: 400
            easing.type: Easing.OutCubic
        }
        SequentialAnimation {
            PauseAnimation {
                duration: 120
            }
            ParallelAnimation {
                NumberAnimation {
                    target: layout
                    property: "opacity"
                    to: 1
                    duration: 350
                    easing.type: Easing.OutCubic
                }
                NumberAnimation {
                    target: layout
                    property: "zoom"
                    to: 1
                    duration: 500
                    easing.type: Easing.OutBack
                }
            }
        }
    }

    Item {
        id: background

        anchors.fill: parent
        opacity: 0

        Item {
            anchors.fill: parent

            layer.enabled: true
            layer.effect: MultiEffect {
                autoPaddingEnabled: false
                blurEnabled: true
                blur: 1
                blurMax: 48
                blurMultiplier: 1
                saturation: 0.15
            }

            Loader {
                anchors.fill: parent
                sourceComponent: Config.lock.useWallpaper ? wallpaperBackground : screencopyBackground
            }
        }

        // Soft pastel wash
        Rectangle {
            anchors.fill: parent
            color: Qt.alpha(Glass.base, 0.4)
        }
    }

    Component {
        id: screencopyBackground

        ScreencopyView {
            captureSource: root.screen
        }
    }

    Component {
        id: wallpaperBackground

        CachingImage {
            path: Wallpapers.current
        }
    }

    GlassLayout {
        id: layout

        property real zoom: 0.94

        anchors.centerIn: parent
        lock: root
        opacity: 0
        scale: Math.min(root.width / width, root.height / height) * zoom
    }
}
