import QtQuick
import QtQuick.Layouts
import qs.common
import qs.services

// Date and time. Click opens the dashboard on the last tab you used.
// A small badge appears for unread notifications, a muted bell when do-not-disturb is on.
Pill {
    id: root

    required property string screenName

    // Left click: dashboard. Right click: straight to notifications.
    onClicked: m => {
        if (m.button === Qt.RightButton) Popups.dashboard("notifications", screenName)
        else Popups.toggle("dashboard", null, screenName)
    }

    StyledText { text: Time.format(Config.dateFormat); color: Theme.subtext1 }
    Rectangle {
        Layout.preferredWidth: 4
        Layout.preferredHeight: 4
        radius: 2
        color: Theme.surface2
    }
    StyledText { text: Time.format(Config.timeFormat); font.bold: true }

    Glyph {
        visible: Notifs.dnd
        text: "\uf1f6"
        color: Theme.overlay1
        font.pixelSize: Theme.fontSmall + 1
    }

    Rectangle {
        visible: Notifs.count > 0 && !Notifs.dnd
        Layout.preferredHeight: 16
        Layout.preferredWidth: Math.max(16, badge.implicitWidth + 8)
        radius: 8
        color: Theme.mauve

        StyledText {
            id: badge
            anchors.centerIn: parent
            text: Notifs.count > 9 ? "9+" : String(Notifs.count)
            color: Theme.base
            font.pixelSize: Theme.fontSmall - 1
            font.bold: true
        }
    }
}
