import QtQuick
import org.kde.kirigami as Kirigami

Kirigami.Icon {
    property string iconName
    source: iconName
    fallback: iconName.length ? decodeURIComponent(Qt.resolvedUrl("../design/icons/" + iconName + ".svg").toString().replace(/^file:\/\//, "")) : ""
    isMask: status === Kirigami.Icon.Error
}
