pragma Singleton

import QtQuick
import Quickshell

Singleton {
    id: config

    readonly property QtObject colors: QtObject {
        // Background Colors — neutral charcoal
        readonly property color bg_darkest: "#0D0E0D"
        readonly property color bg_main:    "#141513"
        readonly property color bg_surface0: "#1C1D19"
        readonly property color bg_surface1: "#252620"
        readonly property color bg_surface2: "#30312A"

        // Foreground / Text Colors — warm off-white
        readonly property color fg_bright: "#F2E5BC"
        readonly property color fg_main:   "#D5CDB5"
        readonly property color fg_muted:  "#A89984"
        readonly property color fg_subtle: "#665C54"

        // Accent Colors — Gruvbox Dark
        readonly property color accent_red:    "#FB4934"
        readonly property color accent_orange: "#FE8019"
        readonly property color accent_yellow: "#FABD2F"
        readonly property color accent_green:  "#B8BB26"
        readonly property color accent_blue:   "#83A598"
        readonly property color accent_purple: "#D3869B"
        readonly property color accent_pink:   "#D3869B"
    }


    readonly property QtObject layout: QtObject {
        readonly property int spacing_sm: 6
        readonly property int spacing_md: 10
        readonly property int spacing_lg: 16

        readonly property int padding_sm: 8
        readonly property int padding_md: 12
        readonly property int padding_lg: 16

        readonly property int radius_sm: 2
        readonly property int radius_md: 6
        readonly property int radius_lg: 12
        readonly property int radius_xl: 16
        readonly property int radius_xxl: 22
        readonly property int radius_full: 9999

        readonly property int border_sm: 2
        readonly property int border_md: 4
        readonly property int border_lg: 6

        readonly property int margin_sm: 8
        readonly property int margin_md: 12
        readonly property int margin_lg: 18
    }

    readonly property QtObject font: QtObject {
        readonly property string family_ui: "JetBrains Mono"
        readonly property string family_mono: "JetBrains Mono Nerd Font"

        readonly property int size_sm: 12
        readonly property int size_md: 14
        readonly property int size_lg: 16
        readonly property int size_xl: 20
        readonly property int size_xxl: 26

        readonly property int weight_normal: 400
        readonly property int weight_bold: 700
        readonly property int weight_bolder: 600
        readonly property int weight_boldest: 900
    }

    readonly property QtObject bar: QtObject {
        readonly property int height: 36

        readonly property QtObject clockWidget: QtObject {
            readonly property string fontFamily: config.font.family_ui
            readonly property int fontSize: config.font.size_lg
            readonly property int height: config.bar.height - 8
            readonly property int width: 200
        }

        readonly property QtObject mpris: QtObject {
            readonly property string fontFamily: config.font.family_ui
            readonly property int fontSize: config.font.size_lg
            readonly property int height: config.bar.height - 8
            readonly property int width: 200
        }

        readonly property QtObject workspaces: QtObject {
            readonly property string fontFamily: config.font.family_ui
            readonly property int fontSize: config.font.size_md
            readonly property int height: config.bar.height - 8

            readonly property QtObject icon: QtObject {
                readonly property int height: 28
                readonly property int width: 28
            }
        }
    }

    readonly property QtObject bezel: QtObject {
        readonly property int thickness: 12
        readonly property int radius: config.layout.radius_xxl
    }

    readonly property QtObject controlPanel: QtObject {
        readonly property int width: 400
        readonly property int height: 800

        readonly property QtObject quickActions: QtObject {
            readonly property int height: 200

            readonly property QtObject module: QtObject {
                readonly property int height: 60
                readonly property int width: 60
            }

            readonly property QtObject slider: QtObject {
                readonly property int height: 12
                readonly property int width: 260
            }
        }

        readonly property QtObject notification: QtObject {
            readonly property QtObject clearButton: QtObject {
                readonly property int height: 28
                readonly property int width: 40
            }

            readonly property QtObject card: QtObject {
                readonly property int height: 100
            }
        }
    }

    readonly property QtObject notification: QtObject {
        readonly property int timeout: 5000

        readonly property QtObject toast: QtObject {
            readonly property int width: 400
            readonly property int height: 100

            readonly property QtObject icon: QtObject {
                readonly property int width: 0.60 * config.notification.toast.height
                readonly property int height: 0.60 * config.notification.toast.height
 
            }
        }
    }

    readonly property QtObject volume: QtObject {
        readonly property int timeout: 3000
        readonly property int width: 360
        readonly property int height: 50
        readonly property int marginBottom: 36
    }

    readonly property QtObject brightness: QtObject {
        readonly property int timeout: 3000
        readonly property int width: 360
        readonly property int height: 50
        readonly property int marginBottom: 36
    }

    readonly property QtObject wallpaper: QtObject {
        readonly property string path: "/home/savvy/dots/wallpapers/undefined - Imgur.png"
    }
}
