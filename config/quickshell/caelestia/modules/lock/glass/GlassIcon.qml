import QtQuick

Text {
    property real size: 24
    property real fill: 0

    color: Glass.ink
    renderType: Text.QtRendering
    textFormat: Text.PlainText
    font.family: "Material Symbols Rounded"
    font.pixelSize: size
    font.variableAxes: ({
            FILL: fill
        })
}
