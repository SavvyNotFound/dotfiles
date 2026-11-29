pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property int brightness

    function brightnessUp() {
        root.changeBrightness("5%+", 5); 
    }

    function brightnessDown() {
        root.changeBrightness("5%-", -5); 
    }

    function changeBrightness(dir, newDelta) {
        let target = root.brightness + newDelta;
        root.brightness = Math.max(1, Math.min(100, target));
        adjustBrightness.direction = dir;
        adjustBrightness.running = true;
    }

    Process {
        id: getBrightness
        command: ["brightnessctl", "-n"]
        stdout: SplitParser {
            onRead: data => {
                let text = data.trim();
                if (text.includes("Current brightness")) {
                    let match = text.match(/\((\d+)%\)/);
                    if (match && match[1]) {
                        let pct = parseInt(match[1]);
                        if (!isNaN(pct)) {
                            // Clamp minimum to 1%
                            root.brightness = Math.max(1, Math.min(100, pct));
                        }
                    }
                }
            }
        }
    }

    Process {
        id: adjustBrightness
        property string direction: "5%+"
        command: ["brightnessctl", "-n 1", "set", direction]
        onExited: {
            getBrightness.running = true;
        }
    }

    Component.onCompleted: {
        getBrightness.running = true
    }
}
