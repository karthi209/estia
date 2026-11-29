import QtQuick
import "../design" as Design
import QtQuick.Controls as Controls
import QtQuick.Layouts
import org.kde.kirigami as Kirigami

RowLayout {
    id: root

    property string iconName: ""
    property string subtitle: ""
    property real value: 0
    property bool muted: false
    property bool iconClickable: false
    property bool editable: true
    property real minimumValue: 0
    property real maximumValue: 100
    property real stepSize: 1
    property string valueSuffix: "%"
    property string accessibleName: "Volume"

    signal valueEdited(real newValue)
    signal iconClicked()

    function focusSlider() {
        slider.forceActiveFocus(Qt.TabFocusReason)
    }

    spacing: Design.Metrics.controlGap

    Controls.AbstractButton {
        id: iconButton
        enabled: root.iconClickable
        Accessible.name: root.muted ? "Unmute " + root.accessibleName : "Mute " + root.accessibleName
        onClicked: root.iconClicked()
        Layout.preferredWidth: Design.Metrics.iconButtonSize
        Layout.preferredHeight: Design.Metrics.iconButtonSize
        Layout.alignment: Qt.AlignTop
        padding: Design.Metrics.tightGap

        background: Rectangle {
            radius: 16
            color: iconButton.hovered || iconButton.activeFocus ? root.palette.light : "transparent"
        }

        contentItem: SymbolicIcon {
            implicitWidth: 22
            implicitHeight: 22
            iconName: root.iconName
            color: root.palette.windowText
            opacity: root.muted ? 0.5 : 1.0
        }
    }

    ColumnLayout {
        Layout.fillWidth: true
        spacing: 2

        Controls.Slider {
            id: slider
            objectName: "slider"

            Layout.fillWidth: true
            Layout.preferredHeight: Design.Metrics.iconButtonSize

            enabled: root.editable
            Accessible.name: root.accessibleName
            from: root.minimumValue
            live: true
            touchDragThreshold: 0
            to: root.maximumValue
            stepSize: root.stepSize
            snapMode: Controls.Slider.SnapAlways
            Kirigami.StyleHints.tickMarkStepSize: -1

            onMoved: root.valueEdited(value)

            Binding {
                target: slider
                property: "value"
                value: root.value
                when: !slider.pressed
                restoreMode: Binding.RestoreNone
            }

        }

        Text {
            visible: root.subtitle.length > 0
            text: root.subtitle
            color: root.palette.placeholderText
            font.pixelSize: Design.Metrics.captionSize

            Layout.fillWidth: true
            elide: Text.ElideRight
        }
    }

    Text {
        text: root.enabled ? Math.round(slider.value) + root.valueSuffix : "—"
        color: root.palette.placeholderText
        font.pixelSize: Design.Metrics.labelSize
        Layout.preferredWidth: Math.max(34, implicitWidth)
        Layout.preferredHeight: Design.Metrics.iconButtonSize
        Layout.alignment: Qt.AlignTop
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: Text.AlignRight
    }
}
