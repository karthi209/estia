import QtQuick
import "../design" as Design
import QtQuick.Controls as Controls

Controls.Button {
    id: root

    font.pixelSize: Design.SlateDark.bodySize
    leftPadding: 12
    rightPadding: 12
    topPadding: 6
    bottomPadding: 6
    implicitHeight: Math.max(32, implicitContentHeight + topPadding + bottomPadding)

    contentItem: Text {
        text: root.text
        font: root.font
        color: root.enabled ? Design.SlateDark.text : Design.SlateDark.inactiveText
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }

    background: Rectangle {
        radius: Design.SlateDark.controlRadius
        color: root.down ? Design.SlateDark.selection : root.hovered ? Design.SlateDark.hover : Design.SlateDark.surface
        border.width: 1
        border.color: root.visualFocus ? Design.SlateDark.accent
            : root.enabled ? Design.SlateDark.controlOutline : Design.SlateDark.separator
        Behavior on color { ColorAnimation { duration: 100 } }
    }
}
