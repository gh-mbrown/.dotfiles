import QtQuick
import QtQuick.Layouts

// Label + value on one line, a meter underneath.
ColumnLayout {
    id: root

    property string glyph: ""
    property string label: ""
    property string detail: ""
    property real value: 0
    property color accent: Theme.mauve

    spacing: 6

    RowLayout {
        Layout.fillWidth: true
        spacing: 8

        Glyph {
            text: root.glyph
            color: root.accent
            Layout.preferredWidth: 18
        }
        StyledText {
            text: root.label
            color: Theme.subtext1
            Layout.fillWidth: true
        }
        StyledText {
            text: root.detail
            font.bold: true
        }
    }

    Meter {
        Layout.fillWidth: true
        value: root.value
        fillColor: root.accent
    }
}
