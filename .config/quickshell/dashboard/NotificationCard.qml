import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Notifications
import Quickshell.Widgets
import qs.common
import qs.services

// One notification. Used in the notification centre and as a toast.
Rectangle {
    id: root

    required property var notif
    property bool toast: false

    readonly property color accent: {
        if (notif.urgency === NotificationUrgency.Critical) return Theme.red
        if (notif.urgency === NotificationUrgency.Low) return Theme.overlay1
        return Theme.mauve
    }

    implicitHeight: content.implicitHeight + 24
    radius: Theme.radius
    color: toast ? Theme.panelBg : Theme.surface0
    border.width: toast ? 1 : 0
    border.color: Theme.surface1

    // Toasts hide themselves after a while but stay in the centre.
    Timer {
        running: root.toast && root.notif.urgency !== NotificationUrgency.Critical && !hover.containsMouse
        interval: {
            const t = root.notif.expireTimeout > 0 ? root.notif.expireTimeout : 6
            return Math.min(t, 12) * 1000
        }
        onTriggered: Notifs.removeToast(root.notif)
    }

    Connections {
        target: root.notif
        function onClosed() {
            Notifs.removeToast(root.notif)
        }
    }

    MouseArea {
        id: hover
        anchors.fill: parent
        hoverEnabled: true
        onClicked: {
            if (root.toast) Notifs.removeToast(root.notif)
        }
    }

    Rectangle {
        anchors.left: parent.left
        anchors.leftMargin: 6
        anchors.verticalCenter: parent.verticalCenter
        width: 3
        height: parent.height - 24
        radius: 2
        color: root.accent
    }

    RowLayout {
        id: content
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.margins: 12
        anchors.leftMargin: 18
        spacing: 12

        ClippingRectangle {
            Layout.alignment: Qt.AlignTop
            implicitWidth: 38
            implicitHeight: 38
            radius: 10
            color: Theme.surface1

            IconImage {
                anchors.fill: parent
                visible: root.notif.image === ""
                source: Util.icon(root.notif.appIcon, "dialog-information")
            }
            Image {
                anchors.fill: parent
                visible: root.notif.image !== ""
                source: root.notif.image
                fillMode: Image.PreserveAspectCrop
                asynchronous: true
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 2

            RowLayout {
                Layout.fillWidth: true

                StyledText {
                    Layout.fillWidth: true
                    text: root.notif.appName
                    color: Theme.subtext0
                    font.pixelSize: Theme.fontSmall
                    elide: Text.ElideRight
                }
                Glyph {
                    text: "\uf00d"
                    font.pixelSize: 12
                    color: closeMouse.containsMouse ? Theme.red : Theme.overlay1

                    MouseArea {
                        id: closeMouse
                        anchors.fill: parent
                        anchors.margins: -6
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.notif.dismiss()
                    }
                }
            }

            StyledText {
                Layout.fillWidth: true
                visible: text !== ""
                text: root.notif.summary
                font.bold: true
                wrapMode: Text.Wrap
                maximumLineCount: 2
                elide: Text.ElideRight
            }

            StyledText {
                Layout.fillWidth: true
                visible: text !== ""
                text: root.notif.body
                color: Theme.subtext1
                textFormat: Text.StyledText
                wrapMode: Text.Wrap
                maximumLineCount: root.toast ? 3 : 5
                elide: Text.ElideRight
            }

            Flow {
                Layout.fillWidth: true
                Layout.topMargin: 4
                spacing: 6
                visible: root.notif.actions.length > 0

                Repeater {
                    model: root.notif.actions

                    Rectangle {
                        id: actionBtn
                        required property var modelData
                        visible: modelData.text !== ""
                        width: actionText.implicitWidth + 20
                        height: 26
                        radius: 13
                        color: actionMouse.containsMouse ? Theme.alpha(root.accent, 0.3) : Theme.surface1

                        StyledText {
                            id: actionText
                            anchors.centerIn: parent
                            text: actionBtn.modelData.text
                            font.pixelSize: Theme.fontSmall
                        }
                        MouseArea {
                            id: actionMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: actionBtn.modelData.invoke()
                        }
                    }
                }
            }
        }
    }
}
