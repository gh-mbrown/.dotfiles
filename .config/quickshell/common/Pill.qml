import QtQuick
import QtQuick.Layouts

// A rounded bar module. Children are laid out in a row.
Rectangle {
    id: root

    default property alias content: row.data
    property bool highlighted: false
    property int hPadding: 10
    readonly property bool hovered: mouse.containsMouse

    signal clicked(var mouse)
    signal scrolled(var wheel)

    implicitWidth: row.implicitWidth + hPadding * 2
    implicitHeight: Theme.barHeight - 12
    radius: Theme.radiusSmall
    color: highlighted ? Theme.surface2 : (hovered ? Theme.surface1 : Theme.alpha(Theme.surface0, 0.6))

    Behavior on color { ColorAnimation { duration: 120 } }

    RowLayout {
        id: row
        anchors.centerIn: parent
        spacing: 8
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
        cursorShape: Qt.PointingHandCursor
        onClicked: m => root.clicked(m)
        onWheel: w => root.scrolled(w)
    }
}
