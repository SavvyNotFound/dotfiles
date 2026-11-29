import QtQuick
import QtQuick.Shapes
import Quickshell
import Quickshell.Wayland

import qs.Config

Scope {
    id: root

    PanelWindow {
        WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
        mask: Region {}

        anchors {
            left: true
            top: true
            bottom: true
            right: true
        }
        color: "transparent"

        Shape {
            id: bezel
            anchors.fill: parent

            ShapePath {
                strokeColor: Config.colors.bg_main
                strokeWidth: 1.5 * Config.bezel.thickness
                fillColor: "transparent"

                startX: Config.bezel.radius
                startY: 0

                PathLine { x: 0 ; y: 0 }
                PathLine { x: bezel.width - Config.bezel.radius; y: 0 }
                PathQuad {
                    x: bezel.width
                    y: Config.bezel.radius
                    controlX: bezel.width
                    controlY: 0
                }
                PathLine { x: bezel.width; y: bezel.height - Config.bezel.radius }
                PathQuad {
                    x: bezel.width - Config.bezel.radius
                    y: bezel.height
                    controlX: bezel.width
                    controlY: bezel.height
                }
                PathLine { x: Config.bezel.radius ; y: bezel.height }
                PathQuad {
                    x: 0
                    y: bezel.height - Config.bezel.radius
                    controlX: 0
                    controlY: bezel.height
                }
                PathLine { x: 0; y: Config.bezel.radius }
                PathQuad {
                    x: Config.bezel.radius
                    y: 0
                    controlX: 0
                    controlY: 0
                }
            }
        }
    }
}
