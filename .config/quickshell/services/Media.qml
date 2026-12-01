pragma Singleton
import Quickshell
import Quickshell.Services.Mpris
import QtQuick

// Picks the player to show: your manual choice, else whatever is playing, else Spotify, else the first.
Singleton {
    id: root

    property var preferred: null

    function isSpotifyPlayer(p) {
        return ((p.identity || "") + " " + (p.desktopEntry || "")).toLowerCase().indexOf("spotify") >= 0
    }

    readonly property var player: {
        const list = Mpris.players.values
        if (root.preferred && list.indexOf(root.preferred) >= 0) return root.preferred
        return list.find(p => p.isPlaying) ?? list.find(p => root.isSpotifyPlayer(p)) ?? list[0] ?? null
    }

    readonly property bool isSpotify: player ? isSpotifyPlayer(player) : false
    readonly property string title: player ? (player.trackTitle || "") : ""
    readonly property string artist: player ? (player.trackArtist || "") : ""
    readonly property string summary: {
        if (!player) return ""
        if (title === "") return player.identity || "Media"
        return artist !== "" ? artist + " – " + title : title
    }
}
