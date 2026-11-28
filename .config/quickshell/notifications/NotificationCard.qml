import Quickshell
import QtQuick
import QtQuick.Layouts

// One notification, used for toasts, the live list and the history list.
Rectangle {
    id: card

    property string appName: ""
    property string appIcon: ""
    property string image: ""
    property string summary: ""
    property string body: ""
    property double time: 0
    property int urgency: 1          // 0 low, 1 normal, 2 critical
    property var actions: []
    property bool clickable: false

    signal dismissed()
    signal activated()
    signal actionTriggered(var action)

    readonly property bool critical: urgency === 2

    readonly property string iconSource: {
        if (image !== "") return image;
        if (appIcon === "") return "";
        if (appIcon.startsWith("/") || appIcon.startsWith("file:") || appIcon.startsWith("image://"))
            return appIcon;
        return Quickshell.iconPath(appIcon, true);
    }

    readonly property bool hasActions: {
        for (let i = 0; i < actions.length; i++)
            if (actions[i].identifier !== "default") return true;
        return false;
    }

    implicitHeight: content.implicitHeight + 24
    radius: 12
    color: (cardMouse.containsMouse && clickable) ? Theme.cardHover : Theme.card
    border.width: 1
    border.color: critical ? Theme.critical : Theme.border

    MouseArea {
        id: cardMouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: card.clickable ? Qt.PointingHandCursor : Qt.ArrowCursor
        onClicked: card.activated()
    }

    RowLayout {
        id: content
        anchors {
            left: parent.left
            right: parent.right
            top: parent.top
            margins: 12
        }
        spacing: 12

        // Icon / image
        Rectangle {
            Layout.alignment: Qt.AlignTop
            Layout.preferredWidth: 40
            Layout.preferredHeight: 40
            radius: 10
            color: Theme.surface2

            Image {
                id: img
                anchors.fill: parent
                source: card.iconSource
                fillMode: Image.PreserveAspectCrop
                sourceSize: Qt.size(96, 96)
                asynchronous: true
                visible: status === Image.Ready
            }

            Text {
                anchors.centerIn: parent
                visible: img.status !== Image.Ready
                text: card.appName.length > 0 ? card.appName[0].toUpperCase() : "?"
                color: Theme.subtext
                font.family: Theme.fontFamily
                font.pixelSize: 18
                font.bold: true
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 2

            // App name, time, close button
            RowLayout {
                Layout.fillWidth: true
                spacing: 6

                Text {
                    Layout.fillWidth: true
                    text: card.appName
                    color: Theme.subtext
                    font.family: Theme.fontFamily
                    font.pixelSize: 12
                    elide: Text.ElideRight
                }

                Text {
                    visible: card.time > 0
                    text: Notifs.timeAgo(card.time)
                    color: Theme.subtext
                    font.family: Theme.fontFamily
                    font.pixelSize: 12
                }

                Rectangle {
                    implicitWidth: 22
                    implicitHeight: 22
                    radius: 11
                    color: closeMouse.containsMouse ? Theme.surface2 : "transparent"

                    Text {
                        anchors.centerIn: parent
                        text: "✕"
                        color: Theme.subtext
                        font.pixelSize: 11
                    }

                    MouseArea {
                        id: closeMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: card.dismissed()
                    }
                }
            }

            Text {
                Layout.fillWidth: true
                visible: text !== ""
                text: card.summary
                color: Theme.text
                font.family: Theme.fontFamily
                font.pixelSize: 14
                font.bold: true
                wrapMode: Text.Wrap
                maximumLineCount: 2
                elide: Text.ElideRight
                textFormat: Text.PlainText
            }

            Text {
                Layout.fillWidth: true
                visible: text !== ""
                text: card.body
                color: Theme.subtext
                font.family: Theme.fontFamily
                font.pixelSize: 13
                wrapMode: Text.Wrap
                maximumLineCount: 4
                elide: Text.ElideRight
                textFormat: Text.StyledText
                onLinkActivated: link => Qt.openUrlExternally(link)
            }

            // Action buttons (the "default" action is triggered by clicking the card)
            Flow {
                Layout.fillWidth: true
                Layout.topMargin: 6
                spacing: 6
                visible: card.hasActions

                Repeater {
                    model: card.actions

                    PillButton {
                        required property var modelData
                        visible: modelData.identifier !== "default"
                        text: modelData.text
                        onClicked: card.actionTriggered(modelData)
                    }
                }
            }
        }
    }
}
