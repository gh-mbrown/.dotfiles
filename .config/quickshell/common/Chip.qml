import QtQuick

// Small rounded toggle/choice button.
Rectangle {
    id: root

    property string text: ""
    property string glyph: ""
    property bool selected: false
    property color accent: Theme.mauve

    signal clicked()

    implicitWidth: row.implicitWidth + 20
    implicitHeight: 28
    radius: height / 2
    color: selected ? Theme.alpha(accent, 0.22) : (mouse.containsMouse ? Theme.surface1 : Theme.surface0)
    opacity: enabled ? 1 : 0.45

    Behavior on color { ColorAnimation { duration: 100 } }

    Row {
        id: row
        anchors.centerIn: parent
        spacing: 6

        Glyph {
            visible: root.glyph !== ""
            text: root.glyph
            font.pixelSize: Theme.fontSmall + 1
            color: root.selected ? root.accent : Theme.subtext1
        }
        StyledText {
            visible: root.text !== ""
            text: root.text
            font.pixelSize: Theme.fontSmall + 1
            color: root.selected ? root.accent : Theme.subtext1
        }
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
