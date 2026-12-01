import QtQuick
import QtQuick.Layouts
import qs.common
import qs.services

// Notification history with do-not-disturb and clear-all.
ColumnLayout {
    id: root

    spacing: 10

    RowLayout {
        Layout.fillWidth: true
        spacing: 6

        SectionTitle {
            Layout.fillWidth: true
            text: Notifs.count > 0 ? Notifs.count + (Notifs.count === 1 ? " notification" : " notifications") : "Notifications"
        }
        Chip {
            glyph: Notifs.dnd ? "\uf1f6" : "\uf0f3"
            text: "Do not disturb"
            accent: Theme.yellow
            selected: Notifs.dnd
            onClicked: Notifs.dnd = !Notifs.dnd
        }
        Chip {
            visible: Notifs.count > 0
            glyph: "\uf1f8"
            text: "Clear"
            onClicked: Notifs.clearAll()
        }
    }

    StyledText {
        visible: Notifs.dnd
        Layout.fillWidth: true
        text: "New notifications are collected here without popups."
        color: Theme.yellow
        font.pixelSize: Theme.fontSmall
        wrapMode: Text.Wrap
    }

    ListView {
        id: list
        visible: Notifs.count > 0
        Layout.fillWidth: true
        Layout.preferredHeight: Math.min(contentHeight, 480)
        spacing: 8
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        model: Array.from(Notifs.all.values).reverse()

        delegate: NotificationCard {
            required property var modelData
            notif: modelData
            width: list.width
        }
    }

    ColumnLayout {
        visible: Notifs.count === 0
        Layout.alignment: Qt.AlignHCenter
        Layout.topMargin: 18
        Layout.bottomMargin: 18
        spacing: 8

        Glyph {
            Layout.alignment: Qt.AlignHCenter
            text: "\uf1f6"
            font.pixelSize: 28
            color: Theme.surface2
        }
        StyledText {
            Layout.alignment: Qt.AlignHCenter
            text: "You're all caught up"
            color: Theme.overlay1
        }
    }
}
