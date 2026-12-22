import QtQuick
import Quickshell
import qs.services
import qs.modules.common
import qs.modules.common.functions
import qs.modules.common.widgets

QuickToggleButton {
    toggled: Appearance.m3colors.darkmode
    buttonIcon: "contrast"

    onClicked: {
        if (Appearance.m3colors.darkmode) {
            Quickshell.execDetached([Directories.wallpaperSwitchScriptPath, "--mode", "light", "--noswitch"]);
        } else {
            Quickshell.execDetached([Directories.wallpaperSwitchScriptPath, "--mode", "dark", "--noswitch"]);
        }
    }

    StyledToolTip {
        text: Translation.tr("Dark Mode | Right-click to configure")
    }
}
