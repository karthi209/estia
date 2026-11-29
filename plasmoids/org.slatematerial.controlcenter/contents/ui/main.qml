import QtQuick
import "design" as Design
import QtQuick.Layouts
import QtQuick.Controls as Controls
import org.kde.plasma.plasmoid
import org.kde.kirigami as Kirigami
import "components"

PlasmoidItem {
    id: root

    activationTogglesExpanded: true
    onExpandedChanged: {
        if (root.expanded)
            Qt.callLater(() => {
                if (root.expanded)
                    root.fullRepresentationItem?.openHome()
            })
    }

    preferredRepresentation: compactRepresentation

    readonly property bool bluetoothOn: !!bluetoothLoader.item?.powered && !bluetoothLoader.item?.blocked
    readonly property bool quietOn: !!notificationLoader.item?.quiet
    readonly property bool awakeOn: !!keepAwakeLoader.item?.active
    readonly property bool nightLightOn: !!nightLightLoader.item?.running && !nightLightLoader.item?.paused
        && nightLightLoader.item.temperature > 0 && nightLightLoader.item.temperature < 6500
    readonly property int statusIconCount: 2 + Number(bluetoothOn) + Number(quietOn) + Number(awakeOn) + Number(nightLightOn)
    readonly property int compactWidth: 2 * Design.Metrics.controlGap
        + statusIconCount * Design.Metrics.statusIconSize + (statusIconCount - 1) * Design.Metrics.tightGap
    readonly property var activeDescriptions: [
        networkLoader.item?.description ?? "",
        audioLoader.item?.deviceName ?? "",
        bluetoothOn ? qsTr("Bluetooth on") : "",
        quietOn ? qsTr("Do Not Disturb on") : "",
        awakeOn ? qsTr("Keep Awake on") : "",
        nightLightOn ? qsTr("Night Light active") : ""
    ].filter(Boolean)

    toolTipMainText: qsTr("Estia")
    toolTipSubText: activeDescriptions.join(" · ")

    Loader {
        id: networkLoader
        asynchronous: true
        source: "backends/PanelNetworkStatus.qml"
    }

    Loader {
        id: bluetoothLoader
        asynchronous: true
        source: "backends/BluetoothBackend.qml"
    }

    Loader {
        id: notificationLoader
        asynchronous: true
        source: "backends/NotificationBackend.qml"
    }

    Loader {
        id: keepAwakeLoader
        asynchronous: true
        source: "backends/KeepAwakeBackend.qml"
    }

    Loader {
        id: nightLightLoader
        asynchronous: true
        source: "backends/NightLightBackend.qml"
    }

    // The panel allocates space from Layout hints, not just implicitWidth.
    Layout.minimumWidth: root.compactWidth
    Layout.preferredWidth: root.compactWidth
    Layout.fillWidth: false

    Loader {
        id: audioLoader
        source: "backends/AudioBackend.qml"
    }

    compactRepresentation: Controls.AbstractButton {
        id: compact
        implicitWidth: root.compactWidth
        implicitHeight: 32

        Layout.minimumWidth: implicitWidth
        Layout.preferredWidth: implicitWidth
        Layout.maximumWidth: implicitWidth
        Layout.fillWidth: false

        property bool wasExpanded: false
        Accessible.name: qsTr("Estia")
        Accessible.description: root.toolTipSubText
        onPressed: wasExpanded = root.expanded

        Rectangle {
            anchors.fill: parent
            anchors.margins: 2
            radius: height / 2
            color: compact.hovered || compact.visualFocus
                ? root.Kirigami.Theme.hoverColor
                : "transparent"
            Behavior on color { ColorAnimation { duration: 100 } }
        }

        RowLayout {
            id: statusIcons
            anchors.centerIn: parent
            spacing: Design.Metrics.tightGap

            Repeater {
                model: [
                    "network",
                    "audio",
                    "bluetooth",
                    "quiet",
                    "awake",
                    "night"
                ]

                SymbolicIcon {
                    visible: {
                        switch (modelData) {
                        case "bluetooth": return root.bluetoothOn
                        case "quiet": return root.quietOn
                        case "awake": return root.awakeOn
                        case "night": return root.nightLightOn
                        default: return true
                        }
                    }
                    iconName: {
                        switch (modelData) {
                        case "network":
                            return networkLoader.item?.iconName ?? "network-offline-symbolic"
                        case "audio":
                            return audioLoader.item?.iconName ?? "audio-volume-muted-symbolic"
                        case "bluetooth":
                            return "bluetooth-symbolic"
                        case "quiet":
                            return "notifications-disabled-symbolic"
                        case "awake":
                            return "keep-awake-symbolic"
                        default:
                            return "night-light-symbolic"
                        }
                    }
                    color: root.Kirigami.Theme.textColor
                    Layout.preferredWidth: Design.Metrics.statusIconSize
                    Layout.preferredHeight: Design.Metrics.statusIconSize
                    Layout.minimumWidth: Design.Metrics.statusIconSize
                    Layout.maximumWidth: Design.Metrics.statusIconSize
                    Layout.minimumHeight: Design.Metrics.statusIconSize
                    Layout.maximumHeight: Design.Metrics.statusIconSize
                }
            }
        }

        onClicked: root.expanded = !wasExpanded
    }

    fullRepresentation: ControlCenter {
        audio: audioLoader.item
        bluetoothBackend: bluetoothLoader.item
        notifications: notificationLoader.item
        keepAwake: keepAwakeLoader.item
        nightLight: nightLightLoader.item
        onDismissRequested: root.expanded = false
        tilePreferences: Plasmoid.configuration.tiles
        onTilePreferencesEdited: value => Plasmoid.configuration.tiles = value
        Layout.minimumWidth: Design.Metrics.popupWidth
        Layout.preferredWidth: Design.Metrics.popupWidth
        Layout.maximumWidth: Design.Metrics.popupWidth
        Layout.minimumHeight: implicitHeight
        Layout.preferredHeight: implicitHeight
        Layout.maximumHeight: implicitHeight
    }
}
