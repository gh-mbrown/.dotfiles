pragma Singleton
import Quickshell
import Quickshell.Services.Pipewire
import QtQuick

Singleton {
    id: root

    // ── Default output ───────────────────────────────────────
    readonly property var sink: Pipewire.defaultAudioSink
    readonly property bool available: ready(sink)
    readonly property real volume: available ? sink.audio.volume : 0
    readonly property bool muted: available ? sink.audio.muted : false
    readonly property string deviceName: nodeName(sink)
    readonly property string glyph: (muted || volume <= 0) ? "\uf026" : (volume < 0.4 ? "\uf027" : "\uf028")

    // ── Default input ────────────────────────────────────────
    readonly property var source: Pipewire.defaultAudioSource
    readonly property bool micAvailable: ready(source)
    readonly property real micVolume: micAvailable ? source.audio.volume : 0
    readonly property bool micMuted: micAvailable ? source.audio.muted : false

    // ── Everything else ──────────────────────────────────────
    readonly property var nodes: Pipewire.nodes.values
    readonly property var sinks: nodes.filter(n => mediaClass(n) === "Audio/Sink")
    readonly property var sources: nodes.filter(n => mediaClass(n) === "Audio/Source")
    readonly property var streams: nodes.filter(n => mediaClass(n) === "Stream/Output/Audio")

    function mediaClass(n) {
        return (n && n.properties) ? (n.properties["media.class"] || "") : ""
    }

    function ready(n) {
        return n !== null && n !== undefined && n.audio !== null && n.audio !== undefined
    }

    function nodeName(n) {
        if (!n) return ""
        const p = n.properties || {}
        return p["application.name"] || n.description || n.nickname || n.name || ""
    }

    function setNodeVolume(n, v) {
        if (ready(n)) n.audio.volume = Math.max(0, Math.min(1, v))
    }

    function toggleNodeMute(n) {
        if (ready(n)) n.audio.muted = !n.audio.muted
    }

    function setVolume(v) { setNodeVolume(sink, v) }
    function toggleMute() { toggleNodeMute(sink) }
    function setMicVolume(v) { setNodeVolume(source, v) }
    function toggleMicMute() { toggleNodeMute(source) }

    function setDefaultSink(n) { Pipewire.preferredDefaultAudioSink = n }
    function setDefaultSource(n) { Pipewire.preferredDefaultAudioSource = n }

    // Pipewire nodes only expose audio properties while something tracks them.
    PwObjectTracker {
        objects: [root.sink, root.source]
    }
}
