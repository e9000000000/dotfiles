import QtQuick

// Niri blurs the live surfaces behind the bar. Tint only the background.
Rectangle {
    color: Qt.rgba(0.063, 0.071, 0.106, 0.79)

    Rectangle {
        anchors { right: parent.right; top: parent.top; bottom: parent.bottom }
        width: parent.width / 40
        color: "#bdd1e9"
        opacity: 0.20
    }
}
