import QtQuick
import Quickshell.Services.SystemTray
import qs.Common
import qs.Services

// Some hosts announce only one removal when a client with multiple icons exits.
// Check the watcher's live registrations once after a batch of removals.
Timer {
    id: registry
    interval: 220
    repeat: false
    readonly property var entries: SystemTray.items.values.slice()
    property var retired: []
    readonly property var current: entries.filter(item => item && !retired.includes(item))
    readonly property var icons: TrayMenuManager.filterHidden(current)
    property int previousSize: 0
    property int revision: 0
    property bool checking: false

    onEntriesChanged: {
        revision++;
        if (retired.length) retired = retired.filter(item => entries.includes(item));
        if (entries.length && (checking || running || entries.length < previousSize)) restart();
        previousSize = entries.length;
        checking = false;
    }

    onTriggered: {
        if (!current.length || !DMSService.isConnected || !DMSService.capabilities.includes("dbus")) return;
        const token = revision;
        const service = "org.kde.StatusNotifierWatcher";
        checking = true;
        DMSService.dbusGetProperty("session", service, "/StatusNotifierWatcher", service, "RegisteredStatusNotifierItems", response => {
            if (token !== revision) return;
            const live = response.result?.value;
            if (!Array.isArray(live) || live.length >= current.length) {
                checking = false;
                return;
            }
            if (!live.length) {
                retired = entries.slice();
                checking = false;
                return;
            }
            const keep = [];
            for (const address of live) {
                const slash = address.indexOf("/");
                const bus = slash === -1 ? address : address.slice(0, slash);
                const path = slash === -1 ? "/StatusNotifierItem" : address.slice(slash);
                DMSService.dbusGetProperty("session", bus, path, "org.kde.StatusNotifierItem", "Id", reply => {
                    if (token !== revision || !checking) return;
                    const name = reply.result?.value;
                    const match = name && current.slice().reverse().find(item => item.id === name && !keep.includes(item));
                    if (!match) {
                        checking = false;
                        return;
                    }
                    keep.push(match);
                    if (keep.length === live.length) {
                        retired = entries.filter(item => !keep.includes(item));
                        checking = false;
                    }
                });
            }
        });
    }
}
