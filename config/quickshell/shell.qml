//@ pragma IconTheme Papirus-Dark

import QtQuick
import Quickshell

import "./Modules/Bar"
import "./Modules/Toast"
import "./Modules/Screen"
import "./Modules/ControlPanel"

ShellRoot {
    Bar {}
    Bezels {}

    Wallpaper {}

    VolumeOSD {}
    BrightnessOSD {}
    Notification {}

    ControlPanel {}
}
