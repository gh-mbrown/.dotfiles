import QtQuick

Item {
    id: root

    property real value: 0                  // 0..1, set from outside
    property color fillColor: Theme.mauve
    property real dragValue: 0
    readonly property bool dragging: mouse.pressed
    readonly property real shown: dragging ? dragValue : value

    signal moved(real newValue)

    implicitWidth: 200
    implicitHeight: 24
    opacity: enabled ? 1 : 0.5

    function setFromX(px) {
        dragValue = Math.max(0, Math.min(1, px / width))
        moved(dragValue)
    }

    Rectangle {
        id: track
        width: parent.width
        height: 8
        radius: 4
        anchors.verticalCenter: parent.verticalCenter
        color: Theme.surface1

        Rectangle {
            height: parent.height
            radius: parent.radius
            width: handle.x + handle.width / 2
            color: root.fillColor
        }
    }

    Rectangle {
        id: handle
        width: mouse.pressed ? 18 : (mouse.containsMouse ? 16 : 14)
        height: width
        radius: width / 2
        anchors.verticalCenter: parent.verticalCenter
        x: root.shown * (root.width - width)
        color: Theme.text

        Behavior on width { NumberAnimation { duration: 100 } }
        Behavior on x { enabled: !root.dragging; NumberAnimation { duration: 90 } }
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onPressed: m => root.setFromX(m.x)
        onPositionChanged: m => { if (pressed) root.setFromX(m.x) }
        onWheel: w => root.moved(Math.max(0, Math.min(1, root.value + (w.angleDelta.y > 0 ? 0.03 : -0.03))))
    }
}
