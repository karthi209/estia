import QtQuick
import "../design" as Design
import QtQuick.Layouts
import QtQuick.Controls as Controls

Rectangle {
    id: root

    property string detailsAccessibleName
    property string primaryAccessibleName
    property string title
    property string subtitle
    property string iconName

    property bool active: false
    property bool hasDetails: false
    property bool canToggle: true
    signal clicked(Item trigger)
    signal detailsRequested(Item trigger)

    implicitHeight: 46
    implicitWidth: 150
    radius: Design.Metrics.controlRadius
    border.width: 1
    border.color: root.active ? root.palette.highlight : root.palette.mid
    color: active ? root.palette.highlight : root.palette.button
    Behavior on color { ColorAnimation { duration: 100 } }

    Rectangle {
        anchors.left: parent.left
        anchors.leftMargin: 4
        anchors.verticalCenter: parent.verticalCenter
        width: 2
        height: 16
        radius: 1
        color: root.palette.highlightedText
        visible: root.active
    }

    RowLayout {
        anchors.fill: parent
        anchors.margins: 3
        spacing: 2

        Controls.AbstractButton {
            id: primary
            Layout.fillWidth: true
            Layout.minimumWidth: 0
            Layout.fillHeight: true
            leftPadding: 7
            rightPadding: 2
            enabled: root.canToggle
            Accessible.name: root.primaryAccessibleName || root.title
            Controls.ToolTip.text: root.title + " · " + root.subtitle
            Controls.ToolTip.visible: hovered && root.subtitle.length > 0
                && (tileTitle.truncated || tileSubtitle.truncated)
            Accessible.description: root.subtitle
            onClicked: root.clicked(primary)

            contentItem: RowLayout {
                spacing: Design.Metrics.tightGap
                SymbolicIcon {
                    iconName: root.iconName

                    color: root.active ? root.palette.highlightedText : root.palette.buttonText
                    Layout.preferredWidth: 16
                    Layout.preferredHeight: 16
                }
                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 1
                    Text {
                        Layout.fillWidth: true
                        elide: Text.ElideRight
                        id: tileTitle
                        text: root.title
                        color: root.active ? root.palette.highlightedText : root.palette.buttonText
                        font.pixelSize: Design.Metrics.bodySize
                        font.weight: Font.DemiBold
                    }
                    Text {
                        Layout.fillWidth: true
                        elide: Text.ElideRight
                        id: tileSubtitle
                        text: root.subtitle
                        color: root.active ? root.palette.highlightedText : root.palette.placeholderText
                        font.pixelSize: Design.Metrics.captionSize
                    }
                }
            }
            background: Rectangle {
                radius: Design.Metrics.controlRadius - 2
                color: !root.active && (primary.hovered || primary.down) ? root.palette.light : "transparent"
                border.width: primary.visualFocus || (root.active && (primary.hovered || primary.down)) ? 1 : 0
                border.color: root.active ? root.palette.highlightedText : root.palette.highlight
            }
        }

        Controls.AbstractButton {
            id: disclosure
            visible: root.hasDetails
            Layout.preferredWidth: 26
            Layout.minimumWidth: 26
            Layout.fillHeight: true
            padding: 5
            Accessible.name: root.detailsAccessibleName || qsTr("%1 details").arg(root.title)
            onClicked: root.detailsRequested(disclosure)
            contentItem: SymbolicIcon {
                iconName: "go-next-symbolic"

                color: root.active ? root.palette.highlightedText : root.palette.buttonText
            }
            background: Rectangle {
                radius: Design.Metrics.controlRadius - 2
                color: !root.active && (disclosure.hovered || disclosure.down) ? root.palette.light : "transparent"
                border.width: disclosure.visualFocus || (root.active && (disclosure.hovered || disclosure.down)) ? 1 : 0
                border.color: root.active ? root.palette.highlightedText : root.palette.highlight
            }
        }
    }
}
