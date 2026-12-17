import QtQuick

Text {
    property real size: 16
    property int weight: Font.Normal

    color: Glass.ink
    renderType: Text.QtRendering
    textFormat: Text.PlainText
    font.family: "Poppins"
    font.pixelSize: size
    font.weight: weight
}
