pragma Singleton

import QtQuick
import qs.modules.common
import qs.modules.common.functions
import qs.services
import Quickshell

Singleton {
    id: root

    property string from: Config.options?.light?.night?.from ?? "19:00"
    property string to: Config.options?.light?.night?.to ?? "06:30"
    property bool automatic: Config.options?.light?.themeMode?.automatic && (Config?.ready ?? true)
    property int clockHour: DateTime.clock.hours
    property int clockMinute: DateTime.clock.minutes
    property int fromMinute: Number(from.split(":")[0]) * 60 + Number(from.split(":")[1])
    property int toMinute: Number(to.split(":")[0]) * 60 + Number(to.split(":")[1])
    property var lastScheduledDark

    onClockMinuteChanged: update()
    onFromChanged: update()
    onToChanged: update()
    onAutomaticChanged: {
        root.lastScheduledDark = undefined;
        root.update();
    }

    function inBetween(value, start, end) {
        if (start < end)
            return value >= start && value <= end;
        return value >= start || value <= end;
    }

    function update() {
        if (!root.automatic) return;
        const now = root.clockHour * 60 + root.clockMinute;
        const scheduledDark = root.inBetween(now, root.fromMinute, root.toMinute);
        if (root.lastScheduledDark === undefined || root.lastScheduledDark !== scheduledDark) {
            root.lastScheduledDark = scheduledDark;
            Quickshell.execDetached([
                Directories.wallpaperSwitchScriptPath,
                "--mode", scheduledDark ? "dark" : "light", "--noswitch"
            ]);
        }
    }

    function load() {
        root.update();
    }
}
