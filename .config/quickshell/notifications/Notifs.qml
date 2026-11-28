pragma Singleton

import Quickshell
import Quickshell.Io
import Quickshell.Services.Notifications
import QtQuick

Singleton {
    id: root

    property bool dnd: false
    property bool centerOpen: false
    property int maxHistory: 200

    property var wrappers: []
    property var history: []

    property double now: Date.now()
    property bool ready: false

    readonly property var popups: centerOpen ? [] : wrappers.filter(w => w.popup).slice(0, 5)

    NotificationServer {
        id: server
        keepOnReload: true
        actionsSupported: true
        bodySupported: true
        bodyMarkupSupported: true
        imageSupported: true
        persistenceSupported: true

        onNotification: n => root.track(n, !root.dnd || n.urgency === NotificationUrgency.Critical)
    }

    Component.onCompleted: {
        const live = server.trackedNotifications.values;
        for (let i = 0; i < live.length; i++)
            track(live[i], false);
    }

    Component {
        id: wrapperComp

        QtObject {
            id: w

            required property var notification
            property bool popup: false
            property double time: Date.now()
            
            readonly property int timeoutMs: notification.urgency === NotificationUrgency.Critical 
                ? 0
                : (notification.expireTimeout > 0 ? notification.expireTimeout * 1000 : 6000)

            property Timer timer: Timer {
                interval: Math.max(1, w.timeoutMs)
                running: w.popup && w.timeoutMs > 0
                onTriggered: w.popup = false
            }

            function show() {
                popup = true;
                if (timeoutMs > 0) timer.restart();
            }
        }
    }

    function track(n, showPopup) {
        n.tracked = true;

        for (let i = 0; i < wrappers.length; i++) {
            if (wrappers[i].notification === n) {
                if (showPopup) wrappers[i].show();
                return;
            }
        }

        const w = wrapperComp.createObject(root, { notification: n, popup: showPopup });
        wrappers = [w].concat(wrappers);
        n.closed.connect(() => root.handleClosed(w));
    }

    function handleClosed(w) {
        const n = w.notification;
        const entry = {
            appName: n.appName,
            appIcon: n.appIcon,
            summary: n.summary,
            body: n.body,
            urgency: n.urgency,
            time: w.time
        };

        history = [entry].concat(history).slice(0, maxHistory);
        wrappers = wrappers.filter(x => x !== w);
        save();
        w.destroy(1000);
    }

    function invokeAction(w, action) {
        action.invoke();
        if (w.notification.resident) w.popup = false;
        else w.notification.dismiss();
    }

    function activate(w) {
        const n = w.notification;
        for (let i = 0; i < n.actions.length; i++) {
            if (n.actions[i].identifier === "default") {
                invokeAction(w, n.actions[i]);
                return;
            }
        }
        w.popup = false;
    }

    function dismissAll() {
        const list = wrappers.slice();
        for (let i = 0; i < list.length; i++)
            list[i].notification.dismiss();
    }

    function removeHistory(index) {
        history = history.filter((_, i) => i !== index);
        save();
    }

    function clearHistory() {
        history = [];
        save();
    }
    
    function timeAgo(ms) {
        const s = Math.max(0, Math.floor((now - ms) / 1000));
        if (s < 60) return "now"
        const m = Math.floor(s / 60);
        if (m < 60) return m + "m ago"
        const h = Math.floor(m / 60);
        if (h < 24) return h + "h ago";
        const d = Math.floor(h / 24);
        if (d < 7) return d + "d ago";
        return Qt.formatDateTime(new Date(ms), "MMM d");
    }

    Timer {
        interval: 30000
        running: true
        repeat: true
        onTriggered: root.now = Date.now()
    }

    function save() {
        if (ready) store.setText(JSON.stringify(history));
    }

    FileView {
        id: store
        path: Quickshell.statePath("notification-history.json")
        printErrors: false

        onLoaded: {
            try {
                const saved = JSON.parse(store.text());
                root.history = root.history.concat(saved)
                    .sort((a, b) => b.time - a.time)
                    .slice(0, root.maxHistory);
            } catch (e) {
                console.warn("Could not parse notification history:", e);
            }
            root.ready = true;
        }
        onLoadFailed: root.ready = true
    }
}
