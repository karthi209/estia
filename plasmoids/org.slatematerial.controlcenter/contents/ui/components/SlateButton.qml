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
        color: root.enabled ? root.palette.windowText : root.palette.mid
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }

    background: Rectangle {
        radius: Design.SlateDark.controlRadius
        color: root.down ? root.palette.dark : root.hovered ? root.palette.light : root.palette.button
        border.width: 1
        border.color: root.visualFocus ? root.palette.highlight
            : root.enabled ? root.palette.midlight : Qt.alpha(root.palette.midlight, 0.75)
        Behavior on color { ColorAnimation { duration: 100 } }
    }
}
