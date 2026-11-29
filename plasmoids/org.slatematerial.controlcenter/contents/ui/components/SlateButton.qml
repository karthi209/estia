import QtQuick
import "../design" as Design
import QtQuick.Controls as Controls

Controls.Button {
    font.pixelSize: Design.Metrics.bodySize
    leftPadding: 12
    rightPadding: 12
    topPadding: 6
    bottomPadding: 6
    implicitHeight: Math.max(32, implicitContentHeight + topPadding + bottomPadding)
}
