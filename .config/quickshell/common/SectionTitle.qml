import QtQuick
import QtQuick.Layouts

// Small uppercase heading with optional right-aligned detail text.
// The detail stays in the layout even when empty so the title can stretch to fill its row.
RowLayout {
    id: root

    property string text: ""
    property string detail: ""

    spacing: 8

    StyledText {
        text: root.text.toUpperCase()
        color: Theme.overlay1
        font.pixelSize: Theme.fontSmall
        font.bold: true
        font.letterSpacing: 0.8
    }
    StyledText {
        Layout.fillWidth: true
        horizontalAlignment: Text.AlignRight
        text: root.detail
        color: Theme.overlay1
        font.pixelSize: Theme.fontSmall
        elide: Text.ElideLeft
    }
}
