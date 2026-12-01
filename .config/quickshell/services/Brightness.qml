pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

// Screen backlight and keyboard backlight via brightnessctl.
// Both hide themselves on machines that don't have them.
Singleton {
    id: root

    // ── Screen ───────────────────────────────────────────────
    property bool available: false
    property real value: 0.5        // 0..1
    property bool dirty: false
    property double lastSet: 0

    // ── Keyboard (first *kbd_backlight* LED found) ───────────
    property string kbdDevice: ""
    readonly property bool kbdAvailable: kbdDevice !== ""
    property int kbdLevel: 0
    property int kbdMax: 0

    function set(v) {
        value = Math.max(0.01, Math.min(1, v))
        lastSet = Date.now()
        dirty = true
        if (!setProc.running) flush()
    }

    function flush() {
        dirty = false
        setProc.command = ["brightnessctl", "-c", "backlight", "-q", "set", Math.round(value * 100) + "%"]
        setProc.running = true
    }

    function setKbd(level) {
        if (!kbdAvailable) return
        kbdLevel = Math.max(0, Math.min(kbdMax, level))
        Quickshell.execDetached(["brightnessctl", "-d", kbdDevice, "-q", "set", String(kbdLevel)])
    }

    Process {
        id: setProc
        onExited: {
            if (root.dirty) root.flush()
        }
    }

    Process {
        id: getProc
        command: ["brightnessctl", "-c", "backlight", "-m"]
        stdout: StdioCollector {
            onStreamFinished: {
                const parts = text.trim().split(",")
                if (parts.length >= 4) {
                    root.available = true
                    // don't fight the slider while it's being dragged
                    if (!setProc.running && !root.dirty && Date.now() - root.lastSet > 1200)
                        root.value = parseInt(parts[3]) / 100
                } else {
                    root.available = false
                }
            }
        }
    }

    // device,class,current,percent,max
    Process {
        id: kbdProc
        command: ["sh", "-c", "brightnessctl -l -m -c leds 2>/dev/null | grep -m1 kbd_backlight"]
        stdout: StdioCollector {
            onStreamFinished: {
                const parts = text.trim().split(",")
                if (parts.length >= 5) {
                    root.kbdDevice = parts[0]
                    root.kbdLevel = parseInt(parts[2])
                    root.kbdMax = parseInt(parts[4])
                } else {
                    root.kbdDevice = ""
                }
            }
        }
    }

    // Picks up changes made by keybinds or other tools.
    Timer {
        interval: 2500
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: {
            if (!getProc.running) getProc.running = true
            if (!kbdProc.running) kbdProc.running = true
        }
    }
}
