import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts

// Full-screen transparent layer (so clicking outside closes it)
// with the actual panel docked to the right edge.
PanelWindow {
    id: win

    property int tab: 0   // 0 = active, 1 = history

    visible: Notifs.centerOpen
    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }
    color: "transparent"
    exclusionMode: ExclusionMode.Normal
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
    WlrLayershell.namespace: "qs-notification-center"

    // Click outside the panel to close
    MouseArea {
        anchors.fill: parent
        onClicked: Notifs.centerOpen = false
    }

    Item {
        anchors.fill: parent
        focus: true
        Keys.onEscapePressed: Notifs.centerOpen = false
        onVisibleChanged: if (visible) forceActiveFocus()

        Rectangle {
            id: panel
            anchors {
                top: parent.top
                bottom: parent.bottom
                right: parent.right
                margins: 12
            }
            width: 420
            radius: 16
            color: Theme.panel
            border.width: 1
            border.color: Theme.border

            // Swallow clicks so they don't hit the "click outside" area
            MouseArea { anchors.fill: parent }

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 16
                spacing: 12

                // Header
                RowLayout {
                    Layout.fillWidth: true

                    Text {
                        Layout.fillWidth: true
                        text: "Notifications"
                        color: Theme.text
                        font.family: Theme.fontFamily
                        font.pixelSize: 20
                        font.bold: true
                    }

                    PillButton {
                        text: Notifs.dnd ? "Do not disturb: on" : "Do not disturb"
                        active: Notifs.dnd
                        onClicked: Notifs.dnd = !Notifs.dnd
                    }
                }

                // Now playing (hidden when nothing is playing)
                MediaCard { Layout.fillWidth: true }

                // Tabs + clear
                RowLayout {
                    Layout.fillWidth: true
                    spacing: 6

                    PillButton {
                        text: "Active (" + Notifs.wrappers.length + ")"
                        active: win.tab === 0
                        onClicked: win.tab = 0
                    }
                    PillButton {
                        text: "History (" + Notifs.history.length + ")"
                        active: win.tab === 1
                        onClicked: win.tab = 1
                    }

                    Item { Layout.fillWidth: true }

                    PillButton {
                        text: win.tab === 0 ? "Clear all" : "Clear history"
                        onClicked: win.tab === 0 ? Notifs.dismissAll() : Notifs.clearHistory()
                    }
                }

                // Lists
                Item {
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    ListView {
                        anchors.fill: parent
                        visible: win.tab === 0
                        model: Notifs.wrappers
                        spacing: 8
                        clip: true
                        boundsBehavior: Flickable.StopAtBounds

                        delegate: NotificationCard {
                            required property var modelData

                            width: ListView.view.width
                            appName: modelData.notification.appName
                            appIcon: modelData.notification.appIcon
                            image: modelData.notification.image
                            summary: modelData.notification.summary
                            body: modelData.notification.body
                            urgency: modelData.notification.urgency
                            actions: modelData.notification.actions
                            time: modelData.time
                            clickable: true

                            onDismissed: modelData.notification.dismiss()
                            onActivated: Notifs.activate(modelData)
                            onActionTriggered: action => Notifs.invokeAction(modelData, action)
                        }
                    }

                    ListView {
                        anchors.fill: parent
                        visible: win.tab === 1
                        model: Notifs.history
                        spacing: 8
                        clip: true
                        boundsBehavior: Flickable.StopAtBounds

                        delegate: NotificationCard {
                            required property var modelData
                            required property int index

                            width: ListView.view.width
                            appName: modelData.appName
                            appIcon: modelData.appIcon
                            summary: modelData.summary
                            body: modelData.body
                            urgency: modelData.urgency
                            time: modelData.time

                            onDismissed: Notifs.removeHistory(index)
                        }
                    }

                    Text {
                        anchors.centerIn: parent
                        visible: (win.tab === 0 ? Notifs.wrappers.length : Notifs.history.length) === 0
                        text: win.tab === 0 ? "No new notifications" : "No history yet"
                        color: Theme.subtext
                        font.family: Theme.fontFamily
                        font.pixelSize: 14
                    }
                }
            }
        }
    }
}
