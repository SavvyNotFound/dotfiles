pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property int volume
    property bool muted

    function setVolume(newVol) {
        root.volume = Math.max(0, Math.min(100, newVol));
        setVol.running = true
    }

    function toggleMute() {
        mute.running = true
        root.muted = !root.muted
    }

    Process {
        id: getVol
        command: ["wpctl", "get-volume", "@DEFAULT_AUDIO_SINK@"]
        stdout: SplitParser {
            onRead: data => {
                let text = data.trim();
                let parts = text.split(" ");
                if (parts.length >= 2) {
                    root.volume = Math.round(parseFloat(parts[1]) * 100);
                    root.muted = text.includes("[MUTED]");
                }
            }
        }
    }

    Process {
        id: setVol
        command: ["wpctl", "set-volume", "@DEFAULT_AUDIO_SINK@", (root.volume / 100).toFixed(2)]
    }

    Process {
        id: mute
        command: ["wpctl", "set-mute", "@DEFAULT_AUDIO_SINK@", "toggle"]
    }

    Component.onCompleted: {
        getVol.running = true
    }
}
