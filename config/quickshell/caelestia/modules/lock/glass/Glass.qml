pragma Singleton

import QtQuick
import Quickshell

// Shared palette for the glass lock screen
Singleton {
    // Theme
    readonly property color brightBlue: "#204A87"
    readonly property color pastelBlue: "#D4E4F7"
    readonly property color softSlate: "#4A5A7B"
    readonly property color base: "#101725"

    readonly property color ink: pastelBlue
    readonly property color inkSoft: Qt.alpha(pastelBlue, 0.6)
    readonly property color glass: Qt.alpha(base, 0.55)
    readonly property color glassStrong: Qt.alpha(base, 0.75)
    readonly property color glassBorder: Qt.alpha(pastelBlue, 0.22)
    readonly property color pill: Qt.alpha(base, 0.85)
    readonly property color dark: brightBlue
    readonly property color card: Qt.alpha(softSlate, 0.45)
    readonly property color shadow: Qt.alpha(base, 0.6)
    readonly property color error: "#ff8a80"
    readonly property string displayFont: "Orbitron"
    readonly property string jpFont: "Noto Sans CJK JP"
}
