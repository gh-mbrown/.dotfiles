import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import "../../services"
import "../../config"
import "."

PanelWindow {
    id: centerWindow

    visible: Notifications.centerOpen
    WlrLayershell {
        layer: WlrLayer.Overlay
        namespace: "quickshell-notification-center"
        keyboardFocus: WlrKeyboardFocus.OnDemand
    }
    exclusiveZone: 0
    color: "transparent"
    anchors {
        top: true
        right: true
        bottom: true
    }
    margins {
        top: 12
        right: 12
        bottom: 12
    }
    implicitWidth: 380

    MouseArea {
        anchors {
            fill: parent
        }
        z: -1
        onClicked: Notifications.closeCenter()
    }

    Rectangle {
        id: panel

        anchors {
            top: parent.top
            right: parent.right
            bottom: parent.bottom
        }
        width: 380
        radius: Config.radius
        color: Config.base
        border {
            width: 1
            color: Config.surface0
        }
        clip: true

        MouseArea {
            anchors {
                fill: parent
            }
            onClicked: {}
        }

        ColumnLayout {
            anchors {
                fill: parent
                margins: 14
            }
            spacing: 10

            RowLayout {
                Layout {
                    fillWidth: true
                }
                spacing: 8

                Label {
                    text: "Notifications"
                    font {
                        pixelSize: 16
                        bold: true
                    }
                    color: Config.text
                    Layout {
                        fillWidth: true
                    }
                }

                Button {
                    text: Notifications.dnd ? "DND: On" : "DND: Off"
                    highlighted: Notifications.dnd
                    onClicked: Notifications.toggleDnd()
                }
            }

            Label {
                visible: Notifications.history.length > 0
                text: Notifications.history.length + " notifications" + (Notifications.history.length === 1 ? "" : "s")
                font {
                    pixelSize: 11
                }
                color: Config.crust
            }

            ColumnLayout {
                visible: Notifications.history.length === 0
                Layout {
                    fillWidth: true
                    fillHeight: true
                    alignment: Qt.AlignCenter
                }

                Label {
                    Layout {
                        alignment: Qt.AlignHCenter
                        text: "No notifications"
                        color: Config.text
                        font.pixelSize: 13
                    }
                }
            }

            ListView {
                visible: Notifications.history.length > 0
                Layout {
                    fillWidth: true
                    fillHeight: true
                }
        }
    }
}
