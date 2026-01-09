import QtQuick 6.0
import QtQuick.Controls 6.0

ApplicationWindow {
    visible: true
    width: 600
    height: 400
    title: "Meine moderne Fedora App"

    // Hintergrundfarbe (KDE-Style)
    color: "#f6f6f6"

    Column {
        anchors.centerIn: parent
        spacing: 20

        Text {
            text: "Willkommen in der QML-Welt"
            font.pixelSize: 24
            color: "#333"
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Button {
            text: "Drück mich"
            anchors.horizontalCenter: parent.horizontalCenter
            onClicked: {
                console.log("Button in QML geklickt!")
                parent.children[0].text = "Es funktioniert!"
            }
        }
    }
}