pragma Singleton

import QtQuick

import Quickshell
import Quickshell.Services.Mpris

import qs.Config

Singleton {
    id: root

    readonly property var activePlayer: undefined
    readonly property var allPlayers: undefined
    readonly property var state: undefined // playing, paused?
}
