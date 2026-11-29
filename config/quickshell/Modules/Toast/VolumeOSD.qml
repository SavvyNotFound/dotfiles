import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts

import qs.Config
import qs.Services

Scope {
    id: root
    property bool visible: false

    Timer {
        id: hideTimer
        interval: Config.volume.timeout
        repeat: false
        onTriggered: {
            root.visible = false;
        }
    }

    function showOsd() {
        root.visible = true;
        hideTimer.restart();
    }

    function updateVolume(newVol) {
        Volume.setVolume(newVol)
        showOsd();
    }

    function toggleMute() {
        Volume.toggleMute()
        showOsd();
    }

    IpcHandler {
        target: "volumeOSD"
        function volumeUp(): void { 
            root.updateVolume(Volume.volume + 5); 
        }
        function volumeDown(): void { 
            root.updateVolume(Volume.volume - 5); 
        }
        function toggleMute(): void { 
            root.toggleMute(); 
        }
    }

    PanelWindow {
        visible: root.visible

        anchors {
            bottom: true
        }

        margins {
            bottom: Config.volume.marginBottom
        }

        WlrLayershell.layer: WlrLayer.Overlay

        implicitWidth: Config.volume.width
        implicitHeight: Config.volume.height
        color: "transparent"
        exclusionMode: ExclusionMode.Ignore

        Rectangle {
            anchors.fill: parent
            color: Config.colors.bg_darkest
            border.color: Config.colors.bg_surface1
            border.width: Config.layout.border_sm
            radius: Config.layout.radius_lg

            RowLayout {
                anchors.fill: parent
                anchors.margins: Config.layout.padding_md
                spacing: Config.layout.spacing_md

                // Icon
                Text {
                    text: Volume.muted || Volume.volume === 0 ? "󰝟 " : (Volume.volume > 75 ? " " : Volume.volume > 50 ? " " : " ")
                    color: Volume.muted ? Config.colors.accent_red : Config.colors.fg_bright
                    font.family: Config.font.family_mono
                    font.pixelSize: Config.font.size_lg
                }

                // track
                Rectangle {
                    id: track
                    Layout.fillWidth: true
                    Layout.preferredHeight: 20
                    color: Config.colors.bg_surface1
                    radius: Config.layout.radius_md

                    // Bar text
                    Text {
                        anchors.centerIn: parent
                        text: Volume.muted ? "MUTED" : Volume.volume + "%"
                        color: Config.colors.fg_bright
                        font.family: Config.font.family_mono
                        font.pixelSize: Config.font.size_sm
                        font.weight: Config.font.weight_bold
                    }

                    // Bar indicator
                    Rectangle {
                        id: fillBar
                        width: parent.width * (Volume.muted ? 0 : (Volume.volume / 100))
                        height: parent.height
                        color: Config.colors.fg_bright
                        radius: Config.layout.radius_md
                        clip: true

                        // Inverted color text
                        Text {
                            x: (track.width - width) / 2
                            y: (parent.height - height) / 2
                            text: Volume.muted ? "MUTED" : Volume.volume + "%"
                            color: Config.colors.bg_darkest
                            font.family: Config.font.family_mono
                            font.pixelSize: Config.font.size_sm
                            font.weight: Config.font.weight_bold
                        }
                    }
                }
            }
        }
    }
}
