pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Services.Notifications

Singleton {
    id: root

    property int maxHistory: 200
    property int timeoutLowMs: 4000
    property int timeoutNormalMs: 6000
    property bool dnd: false
    property bool centerOpen: false
    property int unreadCount: 0
    property var history: []
    property var groupedList: []
    readonly property alias trackedNotifications: server.trackedNotifications

    onHistoryChanged: groupedList = _computeGroups()

    NotificationServer {
        id: server

        actionsSupported: true
        bodySupported: true
        bodyMarkupSupported: true
        bodyImagesSupported: true
        imageSupported: true
        persistenceSupported: true
        actionIconsSupported: false
        inlineReplySupported: false
        keepOnReload: true

        onNotification: (n) => {
            root._logHistory(n)

            if (root.dnd) {
                n.tracked = false
            } else {
                n.tracked = true
                root._armTimeout(n)
            }
        }
    }

    function _urgencyName(u) {
        if (u === NotificationUrgency.Critical) return "critical"
        if (u === NotificationUrgency.Low) return "low"
        return "normal"
    }

    function _logHistory(n) {
        const entry = {
            _key: n.id + ":" + Date.now() + ":" + Math.floor(Math.random() * 10000),
            id: n.id,
            appName: n.appName || "Unknown",
            appIcon: n.appIcon,
            summary: n.summary,
            body: n.body,
            image: n.image,
            urgency: root._urgencyName(n.urgency),
            timestamp: Date.now(),
            read: root.dnd || root.centerOpen
        }

        let next = [entry, ...root.history]
        if (next.length > root.maxHistory) next = next.slice(0, root.maxHistory)
        root.history = next

        if (!entry.read) root.unreadCount++
    }

    function _armTimeout(n) {
        if (n.urgency === NotificationUrgency.Critical) return

        const seconds = n.expireTimeout
        const timeoutMs = seconds > 0
            ? seconds * 1000
            : (n.urgency === NotificationUrgency.Low ? root.timeoutLowMs : root.timeoutNormalMs)

        const timer = Qt.createQmlObject(
            "import QtQuick; Timer { interval: " + timeoutMs + "; running: true; repeat: false }",
            root
        )
        timer.triggered.connect(() => {
            if (n.tracked) n.expire()
            timer.destroy()
        })

        n.closed.connect(() => {
            if (timer) timer.stop()
        })
    }

    function _computeGroups() {
        const groups = {}
        const order = []

        for (const entry of root.history) {
            if (!groups[entry.appName]) {
                groups[entry.appName] = { appName: entry.appName, entries: [] }
                order.push(entry.appName)
            }
            groups[entry.appName].entries.push(entry)
        }

        return order.map(n => groups[n])
    }

    function toggleDnd() {
        root.dnd = !root.dnd
    }

    function toggleCenter() {
        root.centerOpen = !root.centerOpen
        if (root.centerOpen) root.markAllRead()
    }

    function closeCenter() {
        root.centerOpen = false
    }

    function markAllRead() {
        root.unreadCount = 0
        root.history = root.history.map(h => {
            h.read = true
            return h
        })
    }

    function clearHistory() {
        root.history = []
        root.unreadCount = 0
    }

    function removeHistoryEntry(key) {
        root.history = root.history.filter(h => h._key !== key)
    }

    function dismissAllPopups() {
        const items = []
        for (let i = 0; i < server.trackedNotifications.count; i++) {
            items.push(server.trackedNotifications.get(i))
        }
        items.forEach(n => n.dismiss())
    }
}
