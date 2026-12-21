import qs
import qs.services
import qs.modules.common
import qs.modules.common.widgets
import qs.modules.common.functions
import QtQuick
import QtQuick.Layouts
import Quickshell

WindowDialog {
    id: root
    backgroundHeight: 300

    WindowDialogTitle {
        text: Translation.tr("Theme settings")
    }

    WindowDialogSectionHeader {
        text: Translation.tr("Dark mode")
    }

    WindowDialogSeparator {
        Layout.topMargin: -22
        Layout.leftMargin: 0
        Layout.rightMargin: 0
    }

    Column {
        Layout.topMargin: -16
        Layout.fillWidth: true

        ConfigSwitch {
            id: enableNowSwitch
            anchors {
                left: parent.left
                right: parent.right
            }
            iconSize: Appearance.font.pixelSize.larger
            buttonIcon: "check"
            text: Translation.tr("Enable now")
            checked: Appearance.m3colors.darkmode
            onCheckedChanged: {
                if (checked === Appearance.m3colors.darkmode) return;
                Quickshell.execDetached([
                    Directories.wallpaperSwitchScriptPath,
                    "--mode", checked ? "dark" : "light", "--noswitch"
                ]);
            }
        }

        Connections {
            target: Appearance.m3colors
            function onDarkmodeChanged() {
                enableNowSwitch.checked = Appearance.m3colors.darkmode
            }
        }

        ConfigSwitch {
            anchors {
                left: parent.left
                right: parent.right
            }
            iconSize: Appearance.font.pixelSize.larger
            buttonIcon: "night_sight_auto"
            text: Translation.tr("Automatic")
            checked: Config.options.light.themeMode.automatic
            onCheckedChanged: Config.options.light.themeMode.automatic = checked
        }
    }

    WindowDialogButtonRow {
        Item { Layout.fillWidth: true }
        DialogButton {
            buttonText: Translation.tr("Done")
            onClicked: root.dismiss()
        }
    }
}
