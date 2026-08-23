import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import Quickshell.Services.Notifications
import QtQuick
import QtQuick.Layouts

import "themes/catppuccin.js" as Catppuccin

Scope {
    id: root

    NotificationServer {
        id: server
        property bool centerOpen: false
        property ListModel history: ListModel {}
        actionsSupported: true
        bodySupported: true
        imageSupported: true

        onNotification: n => {
            history.insert(0, {
                summary: n.summary,
                body: n.body,
                appName: n.appName,
                urgency: n.urgency,
                time: Qt.formatDateTime(new Date(), "HH:mm")
            })
            n.tracked = true
        }
    }

    IpcHandler {
        target: "notifications"
        function toggle() : void { 
            server.centerOpen = !server.centerOpen 
        }
        function show() : void {
            server.centerOpen = true
        }
        function hide() : void {
            server.centerOpen = false
        }
    }

    PanelWindow {
        anchors {
            top: true
            right: true
        }

        margins {
            top: 12
            right: 12
        }

        implicitWidth: 380
        implicitHeight: Math.max(1, column.implicitHeight)  
        color: "transparent"

        exclusionMode: ExclusionMode.Ignore

        ColumnLayout {
            id: column
            width: parent.width
            spacing: 10

            Repeater {
                model: server.trackedNotifications
                delegate: Rectangle {
                    id: card
                    required property var modelData

                    Timer {
                        running: card.modelData.urgency !== NotificationUrgency.Critical
                        interval: 5000
                        onTriggered: card.modelData.dismiss()
                    }

                    Layout.fillWidth: true
                    Layout.preferredHeight: 60
                    // Layout.preferredHeight: layout.implicitHeigth + 20
                    radius: 8
                    color: Catppuccin.base
                    border.width: 2
                    border.color: modelData.urgency === NotificationUrgency.Critical ? Catppuccin.red : Catppuccin.lavender

                    RowLayout {
                        id: layout
                        anchors {
                            fill: parent
                            margins: 10
                        }
                        spacing: 10

                        Image {
                            Layout.preferredHeight: 36
                            Layout.preferredWidth: 36
                            Layout.alignment: Qt.AlignTop
                            fillMode: Image.PreserveAspectFit
                            visible: source.toString() !== ""
                            source: card.modelData.image || card.modelData.appIcon || ""
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 2

                            Text {
                                Layout.fillWidth: true
                                text: card.modelData.summary
                                color: Catppuccin.teal
                                font {
                                    family: "JetBrainsMono Nerd Font"
                                    pixelSize: 16
                                    bold: true
                                }
                                elide: Text.ElideRight
                            }

                            Text {
                                text: mode.time
                                color: Catppuccin.mantle
                                font {
                                    family: "JetBrainsMono Nerd Font"
                                    pixelSize: 13
                                }
                            }
                            Text {
                                text: "x"
                                color: Catppuccin.mantle
                                font {
                                    family: "JetBrainsMono Nerd Font"
                                    pixelSize: 15
                                }

                                MouseArea {
                                    anchors {
                                        fill: parent
                                    }
                                    onClicked: history.remove(index)
                                }
                            }

                            Text {
                                Layout.fillWidth: true
                                visible: text !== ""
                                text: card.modelData.body
                                color: Catppuccin.text
                                font {
                                    family: "JetBrainsMono Nerd Font"
                                    pixelSize: 15
                                }
                                wrapMode: Text.WordWrap
                            }

                            Text {
                                visible: model.appName !== ""
                                text: model.appName
                                color: Catppuccin.mantle
                                font {
                                    family: "JetBrainsMono Nerd Font"
                                    pixelSize: 13
                                }
                            }
                        }
                    }

                    MouseArea {
                        anchors {
                            fill: parent
                        }
                        onClicked: card.modelData.dismiss()
                    }
                }
            }
        }
    }

    PanelWindow {
        visible: server.centerOpen
        anchors {
            top: true
            right: true
        }
        margins {
            top: 12
            right: 12
        }
        implicitWidth: 380
        implicitHeight: centerCol.implicitHeight + 24
        color: "transparent"
        exclusionMode: ExclusionMode.Ignore
        Rectangle {
            anchors {
                fill: parent
            }
            radius: 10
            color: Catppuccin.base
            border {
                width: 2
                color: Catppuccin.lavender
            }
            ColumnLayout {
                id: centerCol
                spacing: 10
                anchors {
                    fill: parent
                    margins: 12
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 6
                    Text {
                        Layout.fillWidth: true
                        text: server.summary
                        color: Catppuccin.teal
                        elide: Text.ElideRight
                        font {
                            family: "JetBrainsMono Nerd Font"
                            pixelSize: 18
                            bold: true
                        }
                        Text {
                            text: server.time
                            color: Catppuccin.overlay0
                            font {
                                family: "JetBrainsMono Nerd Font"
                                pixelSize: 15
                            }
                        }
                        Text {
                            text: "x"
                            color: Catppuccin.overlay0
                            font {
                                pixelSize: 17
                            }
                            MouseArea {
                                anchors {
                                    fill: parent
                                }
                                onClicked: history.remove(index)
                            }
                        }
                    }
                    Text {
                        Layout {
                            fillWidth: true
                            visibile: server.body !== ""
                            text: server.body
                            color: Catppuccin.peach
                            font {
                                family: "JetBrainsMono Nerd Font"
                                pixelSize: 15
                            }
                            wrapMode: Text.WordWrap
                        }
                    }
                    Text {
                        visible: server.appName !== ""
                        text: server.appName
                        color: Catppuccin.peach
                        font {
                            family: "JetBrainsMono Nerd Font"
                            pixelSize: 15
                        }
                    }
                }
            }
        }
    }
}
