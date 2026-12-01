pragma Singleton
import Quickshell
import Quickshell.Services.Notifications
import QtQuick

// The notification daemon. Stop mako/dunst/swaync first, only one can own the D-Bus name.
Singleton {
    id: root

    property bool dnd: false                    // do not disturb: no toasts, still collected
    property var toasts: []                     // notifications currently shown as popups
    readonly property var all: server.trackedNotifications
    readonly property int count: server.trackedNotifications.values.length

    function addToast(n) {
        const list = toasts.filter(t => t !== n)
        list.push(n)
        toasts = list.slice(-4)
    }

    function removeToast(n) {
        toasts = toasts.filter(t => t !== n)
    }

    function clearAll() {
        const list = Array.from(server.trackedNotifications.values)
        for (const n of list) n.dismiss()
        toasts = []
    }

    NotificationServer {
        id: server

        keepOnReload: true
        bodySupported: true
        bodyMarkupSupported: true
        actionsSupported: true
        imageSupported: true
        persistenceSupported: true

        onNotification: n => {
            n.tracked = true
            if (!root.dnd || n.urgency === NotificationUrgency.Critical)
                root.addToast(n)
        }
    }
}
