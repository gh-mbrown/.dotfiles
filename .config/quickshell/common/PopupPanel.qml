import QtQuick
import qs.common

// Shared look for every dropdown: rounded card, soft fade-in from the bar.
Rectangle {
    id: root

    default property alias content: body.data
    property alias spacing: body.spacing
    property int padding: 16
    property bool shown: false

    implicitWidth: 340
    implicitHeight: body.implicitHeight + padding * 2

    radius: Theme.radius + 4
    color: Theme.panelBg
    border.width: 1
    border.color: Theme.surface1
    opacity: shown ? 1 : 0
    scale: shown ? 1 : 0.96
    transformOrigin: Item.Top

    Behavior on opacity { NumberAnimation { duration: 130 } }
    Behavior on scale { NumberAnimation { duration: 180; easing.type: Easing.OutCubic } }

    Component.onCompleted: shown = true

    // Swallow clicks on empty areas so they don't reach the click-away layer.
    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.AllButtons
        hoverEnabled: true
    }

    Column {
        id: body
        x: root.padding
        y: root.padding
        width: root.width - root.padding * 2
        spacing: 12
    }
}
