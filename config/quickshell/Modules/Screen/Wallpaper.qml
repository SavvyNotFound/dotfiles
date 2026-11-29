import QtQuick
import Quickshell
import Quickshell.Wayland

import qs.Config

Scope {
    id: root

    PanelWindow {
        exclusionMode: ExclusionMode.Ignore

        WlrLayershell.layer: WlrLayer.Background
        WlrLayershell.namespace: "qs-wallpaper"
        anchors {
            top: true
            bottom: true
            left: true
            right: true

        }

        AnimatedImage {
            source: Config.wallpaper.path
            fillMode: Image.PreserveAspectCrop
            anchors.fill: parent
            clip: true
            cache: true
        }
    }
}
