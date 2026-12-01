import QtQuick
import Quickshell
import Quickshell.Hyprland
import qs.common

Rectangle {
    id: root

    required property var screenObj
    readonly property var monitor: Hyprland.monitorFor(screenObj)
    readonly property int activeId: (monitor && monitor.activeWorkspace) ? monitor.activeWorkspace.id : 1
    readonly property int highest: Hyprland.workspaces.values.reduce((m, w) => Math.max(m, w.id), 0)
    readonly property int count: Math.min(10, Math.max(Config.workspaceCount, highest))

    implicitHeight: Theme.barHeight - 12
    implicitWidth: row.implicitWidth + 10
    radius: Theme.radiusSmall
    color: Theme.alpha(Theme.surface0, 0.6)

    Row {
        id: row
        anchors.centerIn: parent
        spacing: 4

        Repeater {
            model: root.count

            Rectangle {
                id: ws

                required property int index
                readonly property int wsId: index + 1
                readonly property bool active: root.activeId === wsId
                readonly property bool occupied: Hyprland.workspaces.values.some(w => w.id === wsId)

                width: active ? 34 : 24
                height: 22
                radius: 8
                color: active ? Theme.mauve : (wsMouse.containsMouse ? Theme.surface1 : "transparent")

                Behavior on width { NumberAnimation { duration: 180; easing.type: Easing.OutCubic } }
                Behavior on color { ColorAnimation { duration: 120 } }

                StyledText {
                    anchors.centerIn: parent
                    text: ws.wsId
                    font.pixelSize: Theme.fontSmall + 1
                    font.bold: ws.active
                    color: ws.active ? Theme.base : (ws.occupied ? Theme.text : Theme.overlay0)
                }

                MouseArea {
                    id: wsMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: Hyprland.dispatch("hl.dsp.focus({ workspace = " + ws.wsId + " })")
                }
            }
        }
    }

    WheelHandler {
        onWheel: e => Hyprland.dispatch("hl.dsp.focus({ workspace = \"" + (e.angleDelta.y > 0 ? "e-1" : "e+1") + "\" })")
    }
}
