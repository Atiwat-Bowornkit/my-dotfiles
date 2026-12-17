import QtQuick
import QtQuick.Effects

Rectangle {
    property bool shadow: true

    color: Glass.glass
    border.width: 1.5
    border.color: Glass.glassBorder

    layer.enabled: shadow
    layer.effect: MultiEffect {
        shadowEnabled: true
        shadowColor: Glass.shadow
        shadowBlur: 0.8
        shadowVerticalOffset: 6
        blurMax: 32
    }
}
