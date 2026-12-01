import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.common
import qs.services
import qs.dashboard

// Notification popups, top-right on the focused monitor.
PanelWindow {
    id: win

    required property var modelData

    screen: modelData
    visible: Notifs.toasts.length > 0
        && Hyprland.focusedMonitor !== null
        && Hyprland.focusedMonitor.name === modelData.name
    anchors { top: true; right: true }
    margins { top: Theme.barHeight + 8; right: 12 }
    exclusionMode: ExclusionMode.Ignore
    implicitWidth: 384
    implicitHeight: Math.max(1, col.implicitHeight)
    color: "transparent"
    WlrLayershell.namespace: "qs-toasts"
    WlrLayershell.layer: WlrLayer.Overlay

    Column {
        id: col
        width: parent.width
        spacing: 8

        Repeater {
            model: Notifs.toasts

            NotificationCard {
                required property var modelData
                notif: modelData
                toast: true
                width: col.width
            }
        }
    }
}
