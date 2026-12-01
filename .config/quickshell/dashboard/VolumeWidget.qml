import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Pipewire
import qs.common
import qs.services

// Output, input and per-app volume, plus device switching.
ColumnLayout {
    id: root

    spacing: 12

    // Per-app streams only report volume while tracked.
    PwObjectTracker { objects: Audio.streams }

    // ── Output ───────────────────────────────────────────────
    SectionTitle { Layout.fillWidth: true; text: "Output"; detail: Audio.deviceName }

    VolumeRow {
        Layout.fillWidth: true
        enabled: Audio.available
        glyph: Audio.glyph
        accent: Theme.blue
        value: Audio.volume
        muted: Audio.muted
        onMoved: v => Audio.setVolume(v)
        onIconClicked: Audio.toggleMute()
    }

    DeviceList {
        Layout.fillWidth: true
        devices: Audio.sinks
        current: Audio.sink
        accent: Theme.blue
        onPicked: n => Audio.setDefaultSink(n)
    }

    // ── Input ────────────────────────────────────────────────
    Divider { visible: Audio.micAvailable }

    SectionTitle {
        visible: Audio.micAvailable
        Layout.fillWidth: true
        text: "Input"
        detail: Audio.nodeName(Audio.source)
    }

    VolumeRow {
        visible: Audio.micAvailable
        Layout.fillWidth: true
        glyph: Audio.micMuted ? "\uf131" : "\uf130"
        accent: Theme.green
        value: Audio.micVolume
        muted: Audio.micMuted
        onMoved: v => Audio.setMicVolume(v)
        onIconClicked: Audio.toggleMicMute()
    }

    DeviceList {
        Layout.fillWidth: true
        devices: Audio.sources
        current: Audio.source
        accent: Theme.green
        onPicked: n => Audio.setDefaultSource(n)
    }

    // ── Apps ─────────────────────────────────────────────────
    Divider { visible: Audio.streams.length > 0 }

    SectionTitle {
        visible: Audio.streams.length > 0
        Layout.fillWidth: true
        text: "Apps"
    }

    Repeater {
        model: Audio.streams

        ColumnLayout {
            id: app
            required property var modelData
            readonly property bool ok: Audio.ready(modelData)

            Layout.fillWidth: true
            spacing: 0

            StyledText {
                Layout.fillWidth: true
                Layout.leftMargin: 42
                text: Audio.nodeName(app.modelData) + ((app.modelData.properties || {})["media.name"] ? "  ·  " + app.modelData.properties["media.name"] : "")
                color: Theme.subtext0
                font.pixelSize: Theme.fontSmall
                elide: Text.ElideRight
            }
            VolumeRow {
                Layout.fillWidth: true
                glyph: app.ok && app.modelData.audio.muted ? "\uf026" : "\uf028"
                accent: Theme.mauve
                value: app.ok ? app.modelData.audio.volume : 0
                muted: app.ok ? app.modelData.audio.muted : false
                onMoved: v => Audio.setNodeVolume(app.modelData, v)
                onIconClicked: Audio.toggleNodeMute(app.modelData)
            }
        }
    }
}
