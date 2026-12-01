import QtQuick
import QtQuick.Layouts

RowLayout {
    id: root

    property string glyph: ""
    property string label: ""
    property color glyphColor: Theme.text
    property color labelColor: Theme.text

    spacing: 5

    Glyph {
        text: root.glyph
        color: root.glyphColor
        Layout.preferredWidth: 16
    }
    StyledText {
        text: root.label
        color: root.labelColor
        visible: root.label !== ""
    }
}
