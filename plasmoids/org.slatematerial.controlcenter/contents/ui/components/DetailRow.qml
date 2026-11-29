import QtQuick
import QtQuick.Controls as Controls
import QtQuick.Layouts
import "../design" as Design

Controls.AbstractButton {
    id: root

    property string title
    property string description
    property string symbol
    property string actionLabel
    property bool selected: false
    property bool actionOnly: false
    signal actionRequested()

    focusPolicy: actionOnly ? Qt.NoFocus : Qt.StrongFocus

    implicitHeight: 54
    leftPadding: 12
    rightPadding: 12
    Accessible.name: title
    Accessible.description: [description, actionLabel].filter(Boolean).join(" · ")

    background: Rectangle {
        radius: Design.SlateDark.controlRadius
        color: !root.actionOnly && (root.hovered || root.down) ? root.palette.light
            : root.selected ? root.palette.dark : root.palette.button
        border.color: root.visualFocus ? root.palette.highlight : Qt.alpha(root.palette.midlight, 0.75)
        border.width: 1
    }

    contentItem: RowLayout {
        spacing: 10

        SymbolicIcon {
            visible: root.symbol.length > 0
            iconName: root.symbol
            color: root.palette.windowText
            Layout.preferredWidth: 18
            Layout.preferredHeight: 18
        }

        ColumnLayout {
            Layout.fillWidth: true
            Layout.minimumWidth: 0
            spacing: 2

            Text {
                Layout.fillWidth: true
                text: root.title
                elide: Text.ElideRight
                color: root.palette.windowText
                font.pixelSize: Design.SlateDark.bodySize
                font.weight: Font.DemiBold
            }
            Text {
                Layout.fillWidth: true
                visible: text.length > 0
                text: root.description
                elide: Text.ElideRight
                color: root.palette.placeholderText
                font.pixelSize: Design.SlateDark.captionSize
            }
        }

        Text {
            visible: !root.actionOnly && root.actionLabel.length > 0
            text: root.actionLabel
            color: root.palette.highlight
            font.pixelSize: Design.SlateDark.captionSize
        }

        SlateButton {
            visible: root.actionOnly && root.actionLabel.length > 0
            text: root.actionLabel
            Accessible.name: qsTr("%1: %2").arg(root.actionLabel).arg(root.title)
            onClicked: root.actionRequested()
        }

        SymbolicIcon {
            visible: root.selected
            iconName: "selection-check-symbolic"
            color: root.palette.highlight
            Layout.preferredWidth: 16
            Layout.preferredHeight: 16
        }
    }
}
