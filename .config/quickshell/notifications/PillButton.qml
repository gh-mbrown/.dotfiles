import QtQuick

Rectangle {
    id: btn

    property string text: ""
    property bool active: false
    signal clicked()

    implicitWidth: label.implicitWidth + 24
    implicitHeight: 28
    radius: height / 2
    color: active ? Theme.accent : (mouse.containsMouse ? Theme.cardHover : Theme.surface2)

    Text {
        id: label
        anchors.centerIn: parent
        text: btn.text
        color: btn.active ? Theme.accentText : Theme.text
        font.family: Theme.fontFamily
        font.pixelSize: 12
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: btn.clicked()
    }
}
