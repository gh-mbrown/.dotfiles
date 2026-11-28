import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts

// Transient popups in the top-right corner.
PanelWindow {
    id: win

    visible: Notifs.popups.length > 0
    anchors {
        top: true
        right: true
    }
    margins {
        top: 12
        right: 12
    }
    implicitWidth: 380
    implicitHeight: col.implicitHeight

    color: "transparent"
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.namespace: "qs-notification-toasts"

    ColumnLayout {
        id: col
        width: parent.width
        spacing: 8

        Repeater {
            model: Notifs.popups

            NotificationCard {
                required property var modelData

                Layout.fillWidth: true
                appName: modelData.notification.appName
                appIcon: modelData.notification.appIcon
                image: modelData.notification.image
                summary: modelData.notification.summary
                body: modelData.notification.body
                urgency: modelData.notification.urgency
                actions: modelData.notification.actions
                time: 0                      // no timestamp on toasts
                clickable: true

                // The X on a toast only hides the toast; it stays in the center.
                onDismissed: modelData.popup = false
                onActivated: Notifs.activate(modelData)
                onActionTriggered: action => Notifs.invokeAction(modelData, action)
            }
        }
    }
}
