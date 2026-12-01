pragma Singleton
import QtQuick
import Quickshell

Singleton {
    id: root

    // ── Catppuccin Mocha ─────────────────────────────────────
    readonly property color rosewater: "#f5e0dc"
    readonly property color flamingo:  "#f2cdcd"
    readonly property color pink:      "#f5c2e7"
    readonly property color mauve:     "#cba6f7"
    readonly property color red:       "#f38ba8"
    readonly property color maroon:    "#eba0ac"
    readonly property color peach:     "#fab387"
    readonly property color yellow:    "#f9e2af"
    readonly property color green:     "#a6e3a1"
    readonly property color teal:      "#94e2d5"
    readonly property color sky:       "#89dceb"
    readonly property color sapphire:  "#74c7ec"
    readonly property color blue:      "#89b4fa"
    readonly property color lavender:  "#b4befe"
    readonly property color text:      "#cdd6f4"
    readonly property color subtext1:  "#bac2de"
    readonly property color subtext0:  "#a6adc8"
    readonly property color overlay2:  "#9399b2"
    readonly property color overlay1:  "#7f849c"
    readonly property color overlay0:  "#6c7086"
    readonly property color surface2:  "#585b70"
    readonly property color surface1:  "#45475a"
    readonly property color surface0:  "#313244"
    readonly property color base:      "#1e1e2e"
    readonly property color mantle:    "#181825"
    readonly property color crust:     "#11111b"

    // ── Surfaces ─────────────────────────────────────────────
    readonly property color barBg:   alpha(base, 0.92)
    readonly property color panelBg: alpha(base, 0.97)

    // ── Type ─────────────────────────────────────────────────
    // Needs a Nerd Font for the icons (e.g. ttf-jetbrains-mono-nerd).
    readonly property string fontFamily: "JetBrainsMono Nerd Font"
    readonly property int fontSize: 13
    readonly property int fontSmall: 11
    readonly property int fontLarge: 16
    readonly property int iconSize: 15

    // ── Metrics ──────────────────────────────────────────────
    readonly property int barHeight: 40
    readonly property int radius: 12
    readonly property int radiusSmall: 8

    function alpha(c, a) {
        return Qt.rgba(c.r, c.g, c.b, a)
    }
}
