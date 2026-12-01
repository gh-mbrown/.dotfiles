import QtQuick
import QtQuick.Layouts

// Mute button + slider + percentage. Used for volume, mic, apps and brightness.
RowLayout {
    id: root

    property string glyph: ""
    property color accent: Theme.blue
    property real value: 0
    property bool muted: false
    property bool clickableIcon: true

    signal moved(real v)
    signal iconClicked()

    spacing: 10

    IconButton {
        size: 32
        glyph: root.glyph
        glyphColor: root.muted ? Theme.overlay1 : root.accent
        hoverColor: root.clickableIcon ? Theme.surface1 : "transparent"
        onClicked: root.iconClicked()
    }
    StyledSlider {
        Layout.fillWidth: true
        value: root.value
        fillColor: root.muted ? Theme.overlay0 : root.accent
        onMoved: v => root.moved(v)
    }
    StyledText {
        Layout.preferredWidth: 40
        horizontalAlignment: Text.AlignRight
        text: Math.round(root.value * 100) + "%"
        color: root.muted ? Theme.overlay1 : Theme.subtext1
    }
}
