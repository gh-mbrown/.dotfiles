import QtQuick
import QtQuick.Layouts
import qs.common
import qs.services

// The panel that opens from the clock: a tab strip plus the current tab's widget.
// Tabs come from Config.dashboardTabs; each loads dashboard/<widget>.qml.
PopupPanel {
    id: root

    // Capabilities a tab can ask for with `requires`.
    readonly property var caps: ({
        backlight: Brightness.available,
        battery: Battery.available
    })
    readonly property var tabs: Config.dashboardTabs.filter(t => !t.requires || caps[t.requires])
    readonly property var current: tabs.find(t => t.id === Popups.tab) ?? tabs[0]

    function step(delta) {
        const i = tabs.indexOf(current)
        Popups.tab = tabs[(i + delta + tabs.length) % tabs.length].id
    }

    implicitWidth: Config.dashboardWidth
    padding: 14
    spacing: 14
    clip: true

    Behavior on implicitHeight { NumberAnimation { duration: 160; easing.type: Easing.OutCubic } }

    // ── Tabs ─────────────────────────────────────────────────
    RowLayout {
        width: parent.width
        spacing: 4

        Repeater {
            model: root.tabs

            Rectangle {
                id: tab

                required property var modelData
                readonly property bool active: root.current && root.current.id === modelData.id
                readonly property int badge: modelData.id === "notifications" ? Notifs.count : 0

                Layout.fillWidth: true
                Layout.preferredWidth: active ? tabRow.implicitWidth + 24 : 36
                implicitHeight: 34
                radius: Theme.radiusSmall
                color: active ? Theme.alpha(Theme.mauve, 0.18) : (tabMouse.containsMouse ? Theme.surface0 : "transparent")

                Behavior on color { ColorAnimation { duration: 100 } }

                Row {
                    id: tabRow
                    anchors.centerIn: parent
                    spacing: 7

                    Glyph {
                        text: tab.modelData.glyph
                        color: tab.active ? Theme.mauve : Theme.overlay2
                        font.pixelSize: Theme.iconSize - 1
                    }
                    StyledText {
                        visible: tab.active
                        text: tab.modelData.label
                        color: Theme.mauve
                        font.bold: true
                    }
                }

                // unread count on the notifications tab
                Rectangle {
                    visible: tab.badge > 0 && !tab.active
                    anchors { top: parent.top; right: parent.right; topMargin: 3; rightMargin: 3 }
                    width: 8
                    height: 8
                    radius: 4
                    color: Theme.mauve
                }

                MouseArea {
                    id: tabMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: Popups.tab = tab.modelData.id
                }
            }
        }
    }

    Rectangle { width: parent.width; height: 1; color: Theme.surface0 }

    // ── Current widget ───────────────────────────────────────
    Loader {
        id: loader
        width: parent.width
        height: item ? item.implicitHeight : 0
        source: root.current ? Qt.resolvedUrl(root.current.widget + ".qml") : ""
        onLoaded: item.width = Qt.binding(() => loader.width)
    }
}
