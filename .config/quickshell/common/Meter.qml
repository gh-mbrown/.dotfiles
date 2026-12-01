import QtQuick

Rectangle {
    id: root

    property real value: 0
    property color fillColor: Theme.mauve

    implicitWidth: 100
    implicitHeight: 8
    radius: height / 2
    color: Theme.surface1

    Rectangle {
        height: parent.height
        radius: parent.radius
        width: parent.width * Math.max(0, Math.min(1, root.value))
        color: root.fillColor

        Behavior on width { NumberAnimation { duration: 350; easing.type: Easing.OutCubic } }
    }
}
