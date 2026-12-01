import QtQuick

Rectangle {
    id: root

    property string glyph: ""
    property color glyphColor: Theme.text
    property color fillColor: "transparent"
    property color hoverColor: Theme.surface1
    property int size: 34
    property int glyphSize: Theme.iconSize

    signal clicked()

    implicitWidth: size
    implicitHeight: size
    radius: size / 2
    color: mouse.containsMouse ? hoverColor : fillColor

    Behavior on color { ColorAnimation { duration: 100 } }

    Glyph {
        anchors.centerIn: parent
        text: root.glyph
        color: root.glyphColor
        font.pixelSize: root.glyphSize
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
