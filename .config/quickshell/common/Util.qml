pragma Singleton
import Quickshell

Singleton {
    // Icon name or absolute path -> something an Image can load.
    function icon(name, fallback) {
        const fb = fallback ?? "application-x-executable"
        if (!name) return Quickshell.iconPath(fb)
        if (name.startsWith("/")) return "file://" + name
        return Quickshell.iconPath(name, fb)
    }

    function pad(n, width) {
        return String(Math.round(n)).padStart(width ?? 2, " ")
    }

    function clamp(v, lo, hi) {
        return Math.max(lo, Math.min(hi, v))
    }

    // seconds -> m:ss or h:mm:ss
    function duration(sec) {
        if (!sec || sec < 0 || isNaN(sec)) return "0:00"
        const s = Math.floor(sec)
        const h = Math.floor(s / 3600)
        const m = Math.floor((s % 3600) / 60)
        const r = s % 60
        const rr = (r < 10 ? "0" : "") + r
        if (h > 0) return h + ":" + (m < 10 ? "0" : "") + m + ":" + rr
        return m + ":" + rr
    }
}
