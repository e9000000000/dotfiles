import QtQuick
import Quickshell
import Quickshell.Io
import qs.Common
import qs.Modules.Plugins
import qs.Modules.DBar.Widgets as Bar
import qs.Services
import qs.Widgets
import "."

PluginComponent {
    id: root
    // The design grid is 40 by 720 at reference size. Dux supplies the scaled bar width.
    readonly property color ink: "#a4c9fe"
    readonly property color capsule: Qt.rgba(0.110,0.123,0.135,0.75)
    readonly property var spaces: NiriService.allWorkspaces.filter(w => !root.parentScreen || w.output === root.parentScreen.name)
    TrayRegistry { id: registry }
    readonly property var icons: registry.icons
    readonly property string layoutText: NiriService.currentKeyboardLayoutIndex === 1 ? "俄" : "英"
    readonly property string netGlyph: {
        if (!NetworkService.networkAvailable) return "lan";
        if (NetworkService.wifiToggling) return "sync";
        if (NetworkService.ethernetConnected || NetworkService.networkStatus === "ethernet") return "lan";
        if (NetworkService.cellularConnected) return "network_cell";
        if (NetworkService.networkStatus === "disconnected") return "wifi_off";
        return NetworkService.wifiSignalIcon || "lan";
    }
    readonly property string soundGlyph: AudioService.sink?.audio ? AudioService.sinkVolumeIconName : "volume_up"
    readonly property int activeSlot: spaces.findIndex(w => w.is_active)
    function stepWorkspace(delta) {
        if (!delta || !spaces.length) return;
        const idx = Math.max(0,Math.min(spaces.length-1,activeSlot + (delta < 0 ? 1 : -1)));
        NiriService.switchToWorkspace(spaces[idx].id);
    }
    function openCalendar(anchor, showNotifications) {
        const loader = showNotifications ? PopoutService.notificationCenterLoader : PopoutService.dankDashPopoutLoader;
        if (!loader) return;
        loader.active = true;
        const view = loader.item;
        if (!view) return;
        if ("triggerScreen" in view) view.triggerScreen = parentScreen;
        surfaceContext.positionPopout(view, anchor, "center", anchor);
        if (!showNotifications) view.requestTab("overview");
        PopoutManager.requestPopout(view, undefined, showNotifications ? "notifications" : "niriRailDash");
    }
    function controls(anchor) {
        const loader = PopoutService.controlCenterLoader;
        if (!loader) return;
        loader.active = true;
        const view = loader.item;
        if (!view) return;
        view.triggerScreen = parentScreen;
        surfaceContext.positionPopout(view,anchor,"right",anchor);
        view.toggle();
        if (view.shouldBeVisible && NetworkService.wifiEnabled) NetworkService.scanWifi();
    }
    function tray(anchor) {
        surfaceContext.positionPopout(flyout,anchor,"right",anchor);
        PopoutManager.requestPopout(flyout,undefined,"niriRailTray");
    }
    function choose(it,button) {
        if (!it) return;
        flyout.close();
        if (button === Qt.MiddleButton) {
            it.secondaryActivate();
        } else if (button === Qt.LeftButton && !it.onlyMenu) {
            it.activate();
        } else if (it.hasMenu) {
            Qt.callLater(() => {
                if (it && root.parentScreen)
                    menu.openFor(it, root.barThickness, Math.max(0, root.parentScreen.height - root.barThickness * 2.4), root.parentScreen, "left");
            });
        } else {
            TrayMenuManager.callContextMenuFallback(it.id, root.barThickness, root.parentScreen.height - root.barThickness * 2.4);
        }
    }
    Bar.TrayContextMenu { id: menu }
    PluginPopout {
        id: flyout
        pluginId: "niriRail"
        layerNamespace: "dms:niriRailTray"
        contentWidth: Math.min(7, Math.max(4,root.icons.length))*40+32
        triggerScreen: root.parentScreen
        pluginContent: Component {
            Column {
                spacing: 6
                Grid {
                    anchors.horizontalCenter: parent.horizontalCenter
                    columns: 7
                    Repeater {
                        model: root.icons
                        delegate: Rectangle {
                            id: entry
                            required property var modelData
                            width: 40
                            height: 40
                            radius: 11
                            color: click.containsMouse ? "#26394e" : "transparent"
                            Bar.TrayItemIcon {
                                anchors.centerIn: parent
                                width: 22
                                height: 22
                                iconSize: 22
                                trayItem: entry.modelData
                                source: TrayMenuManager.iconSourceFor(entry.modelData)
                            }
                            MouseArea {
                                id: click
                                anchors.fill: parent
                                acceptedButtons: Qt.LeftButton | Qt.MiddleButton | Qt.RightButton
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onEntered: caption.hovered = entry.modelData
                                onExited: if (caption.hovered === entry.modelData) caption.hovered = null
                                onClicked: m => root.choose(entry.modelData,m.button)
                                onWheel: wheel => entry.modelData.scroll(wheel.angleDelta.y, false)
                            }
                        }
                    }
                }
                Text {
                    id: caption
                    property var hovered: null
                    readonly property var activeItem: root.icons.includes(hovered) ? hovered : null
                    width: parent.width
                    horizontalAlignment: Text.AlignHCenter
                    elide: Text.ElideRight
                    font.family: Theme.fontFamily
                    font.pixelSize: 13
                    color: Theme.surfaceText
                    text: activeItem?.tooltipTitle || activeItem?.title || activeItem?.id || (root.icons.length ? "System tray" : "No tray icons")
                }
            }
        }
    }

    // MemAvailable includes memory that Linux can reclaim without swapping.
    FileView {
        id: memory
        property string digits: "--"
        path: "/proc/meminfo"
        preload: true
        onLoaded: {
            const info = text();
            const total = Number(/^MemTotal:\s+(\d+)/m.exec(info)?.[1]);
            const available = Number(/^MemAvailable:\s+(\d+)/m.exec(info)?.[1]);
            if (total > 0 && Number.isFinite(available)) {
                const percent = Math.round(100 * (total - available) / total);
                digits = String(Math.max(0, Math.min(99, percent))).padStart(2, "0");
            }
        }
    }
    Timer {
        interval: 2000
        repeat: true
        running: true
        onTriggered: memory.reload()
    }

    SystemClock { id: clock; precision: SystemClock.Minutes }
    FontLoader { id: han; source: Qt.resolvedUrl("LayoutHan.ttf") }
    FontLoader { id: inter; source: Qt.resolvedUrl("InterVariable.ttf") }
    FontLoader { id: symbols; source: Qt.resolvedUrl("SidebarSymbols.ttf") }
    // The font is a local subset. Its private-use characters are assigned by Material Symbols.
    readonly property var codepoints: ({
        "developer_board": "\ue30d",
        "lan": "\ueb2f",
        "network_cell": "\ue1b9",
        "wifi_off": "\ue648",
        "wifi": "\ue63e",
        "wifi_1_bar": "\ue4ca",
        "wifi_2_bar": "\ue4d9",
        "sync": "\ue627",
        "network_wifi": "\ue1ba",
        "network_wifi_1_bar": "\uebe4",
        "network_wifi_2_bar": "\uebd6",
        "network_wifi_3_bar": "\uebe1",
        "headphones": "\uf01f",
        "volume_up": "\ue050",
        "volume_down": "\ue04d",
        "volume_mute": "\ue04e",
        "volume_off": "\ue04f"
    })
    component Label: Text {
        color: root.ink
        font.family: inter.name
        font.pixelSize: 12
        font.weight: Font.Normal
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        width: 28
        height: 15
        renderType: Text.QtRendering
    }
    component Figures: Row {
        id: digits
        required property string text
        x: 7
        Label { width: 7; text: digits.text.charAt(0) }
        Label { width: 7; text: digits.text.charAt(1) }
    }
    component Symbol: Text {
        required property string name
        required property int size
        width: size
        height: size
        anchors.horizontalCenter: parent.horizontalCenter
        text: root.codepoints[name] ?? root.codepoints.wifi
        font.family: symbols.name
        font.pixelSize: size
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: Text.AlignHCenter
        antialiasing: true
        color: root.ink
    }
    component Button: Rectangle {
        id: pill
        x: 6
        width: 28
        radius: 14
        property bool plain: false
        color: hit.pressed ? "#394b61" : hit.containsMouse ? "#2a3440" : plain ? "transparent" : root.capsule
        signal action(int button)
        signal scrolled(real delta)
        MouseArea {
            id: hit
            anchors.fill: parent
            anchors.leftMargin: -6
            anchors.rightMargin: -6
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
            onClicked: e => pill.action(e.button)
            onWheel: e => pill.scrolled(e.angleDelta.y)
        }
    }

    verticalBarPill: Component {
        Item {
            id: track
            implicitWidth: root.barThickness
            implicitHeight: root.parentScreen?.height ?? 720
            readonly property real unit: Math.max(0.25, Math.min(width/40, height/600))
            Backdrop { anchors.fill: parent }
            MouseArea {
                anchors.fill: parent
                acceptedButtons: Qt.NoButton
                onWheel: e => root.stepWorkspace(e.angleDelta.y)
            }
            Item {
                id: surface
                width: 40
                height: track.height / track.unit
                transformOrigin: Item.TopLeft
                scale: track.unit
                x: (track.width - 40 * scale) / 2
                Button {
                    y: 4
                    height: 28
                    plain: true
                    LauncherLogo {
                        anchors.centerIn: parent
                        mode: "compositor"
                        size: 20
                        colorOverride: "#a4caff"
                        loadScale: track.unit
                    }
                    onAction: b => {
                        if (b === Qt.RightButton) NiriService.toggleOverview();
                        else PopoutService.toggleDankLauncherV2(false);
                    }
                    onScrolled: delta => root.stepWorkspace(delta)
                }
                Rectangle {
                    id: switcher
                    x: 6
                    y: 36
                    width: 28
                    visible: root.spaces.length > 0
                    readonly property real step: Math.min(27.6, (surface.height / 2 - 118) / Math.max(root.spaces.length, 1))
                    height: 23.8 + step * root.spaces.length
                    radius: 14
                    color: root.capsule
                    Repeater {
                        model: root.spaces.length
                        delegate: Item {
                            id: space
                            required property int index
                            readonly property var desktop: root.spaces[index]
                            readonly property bool current: desktop?.is_active ?? false
                            x: -6
                            y: 7 + index * switcher.step + (index > root.activeSlot ? 9.8 : 0)
                            width: 40
                            height: switcher.step + (current ? 9.8 : 0)
                            Behavior on y {
                                enabled: !Theme.reduceMotion
                                NumberAnimation { duration: 150; easing.type: Easing.OutCubic }
                            }
                            Behavior on height {
                                enabled: !Theme.reduceMotion
                                NumberAnimation { duration: 150; easing.type: Easing.OutCubic }
                            }
                            Rectangle {
                                x: 13
                                y: 4
                                width: 14
                                height: Math.max(3, parent.height - 8)
                                radius: 7
                                color: space.current ? root.ink : space.desktop?.is_urgent ? "#f5b2a1" : chooseSpace.containsMouse ? "#898f99" : "#4de1dfe7"
                            }
                            MouseArea {
                                id: chooseSpace
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: if (space.desktop) NiriService.switchToWorkspace(space.desktop.id)
                                onWheel: e => root.stepWorkspace(e.angleDelta.y)
                            }
                        }
                    }
                }
                Button {
                    id: timePill
                    y: surface.height / 2 - 47
                    height: 94
                    readonly property date timeValue: clock.date
                    Figures { y: 11; text: Qt.formatDateTime(timePill.timeValue,"HH") }
                    Figures { y: 26; text: Qt.formatDateTime(timePill.timeValue,"mm") }
                    Rectangle { x: 10; y: 46; width: 8; height: 1; color: "#55575e" }
                    Figures { y: 53; text: Qt.formatDateTime(timePill.timeValue,"dd") }
                    Figures { y: 68; text: Qt.formatDateTime(timePill.timeValue,"MM") }
                    onAction: b => root.openCalendar(timePill, b === Qt.RightButton)
                    onScrolled: delta => root.stepWorkspace(delta)
                }
                Button {
                    y: surface.height - 162
                    height: 37
                    Label {
                        anchors.centerIn: parent
                        font.family: han.name
                        font.pixelSize: 13
                        height: 18
                        text: root.layoutText
                    }
                    onAction: NiriService.cycleKeyboardLayout()
                    onScrolled: NiriService.cycleKeyboardLayout()
                }
                Button {
                    id: status
                    y: surface.height - 121
                    height: 53
                    Symbol { y: 11; name: "developer_board"; size: 15 }
                    Figures { y: 27; text: memory.digits }
                    onAction: root.tray(status)
                }
                Button {
                    id: gear
                    // The shell looks up this button to position the control center on Super+S.
                    Binding {
                        target: root.surfaceContext?.host ?? null
                        property: "controlCenterButtonRef"
                        value: gear
                        when: !!root.surfaceContext?.host
                    }
                    y: surface.height - 64
                    height: 60
                    Symbol { y: 11; name: root.netGlyph; size: 17 }
                    Symbol { y: 32; name: root.soundGlyph; size: 17 }
                    onAction: b => {
                        if (b === Qt.MiddleButton) AudioService.toggleMute();
                        else root.controls(gear);
                    }
                    onScrolled: delta => AudioService.adjustDefaultSinkVolume(Math.max(1,AudioService.wheelVolumeStep), delta > 0 ? 1 : -1)
                }
            }
        }
    }
}
