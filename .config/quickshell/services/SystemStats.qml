pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root

    readonly property int historyLength: 40
    property real cpuUsage: 0           // 0..1
    property real memUsage: 0           // 0..1
    property real memUsedGb: 0
    property real memTotalGb: 0
    property real diskUsage: 0          // 0..1, root filesystem
    property int cpuTemp: 0             // °C, 0 = unknown
    property var cpuHistory: Array(40).fill(0)
    property string uptime: ""
    property var topProcs: []           // [{ name, cpu, mem }], only refreshed while someone wants it
    property bool wantProcs: false      // set by the system widget while it's visible

    property real prevIdle: 0
    property real prevTotal: 0

    function parseStat(t) {
        const m = t.match(/^cpu\s+(.+)$/m)
        if (!m) return
        const v = m[1].trim().split(/\s+/).map(Number)
        const idle = v[3] + (v[4] || 0)
        const total = v.slice(0, 8).reduce((a, b) => a + b, 0)
        const dTotal = total - prevTotal
        const dIdle = idle - prevIdle
        if (prevTotal > 0 && dTotal > 0) {
            cpuUsage = Math.max(0, Math.min(1, 1 - dIdle / dTotal))
            cpuHistory = cpuHistory.slice(1).concat([cpuUsage])
        }
        prevIdle = idle
        prevTotal = total
    }

    function parseMem(t) {
        const total = parseInt((t.match(/MemTotal:\s+(\d+)/) || [])[1])
        const avail = parseInt((t.match(/MemAvailable:\s+(\d+)/) || [])[1])
        if (!total || isNaN(avail)) return
        memTotalGb = total / 1048576
        memUsedGb = (total - avail) / 1048576
        memUsage = (total - avail) / total
    }

    function parseUptime(t) {
        const s = Math.floor(parseFloat(t))
        if (isNaN(s)) return
        const d = Math.floor(s / 86400)
        const h = Math.floor((s % 86400) / 3600)
        const m = Math.floor((s % 3600) / 60)
        uptime = (d > 0 ? d + "d " : "") + (d > 0 || h > 0 ? h + "h " : "") + m + "m"
    }

    FileView {
        id: uptimeFile
        path: "/proc/uptime"
        onLoaded: root.parseUptime(uptimeFile.text())
    }

    // Second sample of top, so %CPU is current rather than averaged since boot.
    Process {
        id: procsProc
        command: ["sh", "-c", "top -b -n 2 -d 0.7 -o %CPU -w 200 | awk '/^ *PID/{n++; next} n==2' | head -n 5"]
        stdout: StdioCollector {
            onStreamFinished: {
                const out = []
                for (const line of text.split("\n")) {
                    const f = line.trim().split(/\s+/)
                    if (f.length < 12) continue
                    out.push({ name: f.slice(11).join(" "), cpu: parseFloat(f[8]), mem: parseFloat(f[9]) })
                }
                root.topProcs = out
            }
        }
    }

    FileView {
        id: statFile
        path: "/proc/stat"
        onLoaded: root.parseStat(statFile.text())
    }

    FileView {
        id: memFile
        path: "/proc/meminfo"
        onLoaded: root.parseMem(memFile.text())
    }

    // First CPU-ish hwmon sensor, falling back to thermal_zone0 (millidegrees).
    Process {
        id: tempProc
        command: ["sh", "-c", "for h in /sys/class/hwmon/hwmon*; do case \"$(cat $h/name 2>/dev/null)\" in coretemp|k10temp|zenpower|cpu_thermal) cat $h/temp1_input 2>/dev/null && exit 0;; esac; done; cat /sys/class/thermal/thermal_zone0/temp 2>/dev/null"]
        stdout: StdioCollector {
            onStreamFinished: {
                const v = parseInt(text)
                if (!isNaN(v)) root.cpuTemp = Math.round(v > 1000 ? v / 1000 : v)
            }
        }
    }

    Process {
        id: diskProc
        command: ["sh", "-c", "df --output=pcent / | tail -n1"]
        stdout: StdioCollector {
            onStreamFinished: {
                const v = parseInt(text)
                if (!isNaN(v)) root.diskUsage = v / 100
            }
        }
    }

    Timer {
        interval: 2000
        running: true
        repeat: true
        onTriggered: {
            statFile.reload()
            memFile.reload()
            uptimeFile.reload()
            if (!tempProc.running) tempProc.running = true
            if (root.wantProcs && !procsProc.running) procsProc.running = true
        }
    }

    onWantProcsChanged: if (wantProcs && !procsProc.running) procsProc.running = true

    Timer {
        interval: 30000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: {
            if (!diskProc.running) diskProc.running = true
        }
    }
}
