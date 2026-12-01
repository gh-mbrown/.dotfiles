import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import Quickshell.Widgets
import qs.common
import qs.services

// Fuzzy application launcher. Opens centred over a dimmed screen.
PanelWindow {
    id: win

    required property var modelData
    readonly property var results: search(input.text)

    // Subsequence match with bonuses for prefixes, word starts and runs.
    // Returns -1 for no match, otherwise a score >= 1.
    function fuzzy(q, text) {
        if (!text) return -1
        const t = text.toLowerCase()
        let qi = 0, score = 0, streak = 0, last = -2
        for (let i = 0; i < t.length && qi < q.length; i++) {
            if (t.charCodeAt(i) !== q.charCodeAt(qi)) continue
            let s = 1
            if (i === 0) s += 10
            else if (" -_./".indexOf(t[i - 1]) >= 0) s += 8
            if (last === i - 1) { streak++; s += 4 * streak } else streak = 0
            score += s
            last = i
            qi++
        }
        if (qi < q.length) return -1
        if (t.startsWith(q)) score += 30
        else if (t.indexOf(q) >= 0) score += 15
        return Math.max(1, score - (t.length - q.length) * 0.2)
    }

    function search(query) {
        const q = query.trim().toLowerCase()
        const list = DesktopEntries.applications.values.filter(e => !e.noDisplay)
        if (q === "") return list.slice().sort((a, b) => a.name.localeCompare(b.name))

        const scored = []
        for (const e of list) {
            let s = fuzzy(q, e.name)
            const g = fuzzy(q, e.genericName)
            if (g > 0) s = Math.max(s, g * 0.6)
            const k = fuzzy(q, (e.keywords || []).join(" "))
            if (k > 0) s = Math.max(s, k * 0.5)
            if (s <= 0 && e.comment && e.comment.toLowerCase().indexOf(q) >= 0) s = 3
            if (s > 0) scored.push({ entry: e, score: s })
        }
        scored.sort((a, b) => b.score - a.score)
        return scored.slice(0, 50).map(x => x.entry)
    }

    function launch(entry) {
        if (!entry) return
        Popups.close()
        if (entry.runInTerminal)
            Quickshell.execDetached([Config.terminal, "-e"].concat(Array.from(entry.command)))
        else
            entry.execute()
    }

    screen: modelData
    visible: Popups.active === "launcher" && Popups.screen === modelData.name
    anchors { top: true; bottom: true; left: true; right: true }
    exclusionMode: ExclusionMode.Ignore
    color: "transparent"
    WlrLayershell.namespace: "qs-launcher"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: visible ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

    onVisibleChanged: {
        if (visible) {
            input.text = ""
            list.currentIndex = 0
            input.forceActiveFocus()
            showAnim.restart()
        }
    }

    Rectangle {
        anchors.fill: parent
        color: Theme.alpha(Theme.crust, 0.5)

        MouseArea {
            anchors.fill: parent
            onClicked: Popups.close()
        }
    }

    ParallelAnimation {
        id: showAnim
        NumberAnimation { target: card; property: "opacity"; from: 0; to: 1; duration: 140 }
        NumberAnimation { target: card; property: "scale"; from: 0.97; to: 1; duration: 180; easing.type: Easing.OutCubic }
    }

    Rectangle {
        id: card

        width: Math.min(620, parent.width - 40)
        height: col.implicitHeight + 28
        x: (parent.width - width) / 2
        y: Math.max(60, parent.height * 0.16)
        radius: 20
        color: Theme.panelBg
        border.width: 1
        border.color: Theme.surface1
        transformOrigin: Item.Top

        // keep clicks on the card from closing the launcher
        MouseArea { anchors.fill: parent }

        ColumnLayout {
            id: col
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: 14
            spacing: 10

            RowLayout {
                Layout.fillWidth: true
                Layout.leftMargin: 6
                spacing: 12

                Glyph {
                    text: "\uf002"
                    color: Theme.mauve
                    font.pixelSize: 18
                }

                TextInput {
                    id: input
                    Layout.fillWidth: true
                    Layout.preferredHeight: 34
                    verticalAlignment: TextInput.AlignVCenter
                    color: Theme.text
                    selectionColor: Theme.mauve
                    selectedTextColor: Theme.base
                    font.family: Theme.fontFamily
                    font.pixelSize: 18
                    clip: true
                    focus: true

                    onTextChanged: list.currentIndex = 0

                    Keys.onPressed: event => {
                        const ctrl = (event.modifiers & Qt.ControlModifier) !== 0
                        switch (event.key) {
                        case Qt.Key_Escape:
                            Popups.close()
                            event.accepted = true
                            break
                        case Qt.Key_Return:
                        case Qt.Key_Enter:
                            win.launch(win.results[list.currentIndex])
                            event.accepted = true
                            break
                        case Qt.Key_Down:
                        case Qt.Key_Tab:
                            list.incrementCurrentIndex()
                            event.accepted = true
                            break
                        case Qt.Key_Up:
                        case Qt.Key_Backtab:
                            list.decrementCurrentIndex()
                            event.accepted = true
                            break
                        case Qt.Key_J:
                        case Qt.Key_N:
                            if (ctrl) {
                                list.incrementCurrentIndex()
                                event.accepted = true
                            }
                            break
                        case Qt.Key_K:
                        case Qt.Key_P:
                            if (ctrl) {
                                list.decrementCurrentIndex()
                                event.accepted = true
                            }
                            break
                        }
                    }

                    StyledText {
                        anchors.fill: parent
                        visible: input.text === ""
                        text: "Search applications"
                        color: Theme.overlay0
                        font.pixelSize: 18
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 1
                color: Theme.surface1
                visible: list.count > 0
            }

            ListView {
                id: list
                Layout.fillWidth: true
                Layout.preferredHeight: Math.min(contentHeight, 8 * 50)
                visible: count > 0
                clip: true
                spacing: 2
                model: win.results
                currentIndex: 0
                keyNavigationWraps: true
                boundsBehavior: Flickable.StopAtBounds

                onCurrentIndexChanged: positionViewAtIndex(currentIndex, ListView.Contain)

                delegate: Rectangle {
                    id: row

                    required property var modelData
                    required property int index
                    readonly property bool current: ListView.isCurrentItem

                    width: ListView.view.width
                    height: 48
                    radius: 12
                    color: current ? Theme.alpha(Theme.mauve, 0.18) : (rowMouse.containsMouse ? Theme.surface0 : "transparent")

                    RowLayout {
                        anchors.fill: parent
                        anchors.leftMargin: 12
                        anchors.rightMargin: 12
                        spacing: 12

                        IconImage {
                            implicitSize: 30
                            source: Util.icon(row.modelData.icon)
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 0

                            StyledText {
                                Layout.fillWidth: true
                                text: row.modelData.name
                                font.pixelSize: 14
                                color: row.current ? Theme.mauve : Theme.text
                                elide: Text.ElideRight
                            }
                            StyledText {
                                Layout.fillWidth: true
                                visible: text !== ""
                                text: row.modelData.genericName || row.modelData.comment || ""
                                color: Theme.subtext0
                                font.pixelSize: Theme.fontSmall
                                elide: Text.ElideRight
                            }
                        }

                        StyledText {
                            visible: row.current
                            text: "enter"
                            color: Theme.overlay1
                            font.pixelSize: Theme.fontSmall
                        }
                    }

                    MouseArea {
                        id: rowMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: win.launch(row.modelData)
                    }
                }
            }

            StyledText {
                Layout.alignment: Qt.AlignHCenter
                visible: list.count === 0 && input.text !== ""
                text: "No applications match “" + input.text + "”"
                color: Theme.overlay1
            }

            StyledText {
                Layout.alignment: Qt.AlignHCenter
                text: "↑ ↓ to move   enter to open   esc to close"
                color: Theme.overlay0
                font.pixelSize: Theme.fontSmall
            }
        }
    }
}
