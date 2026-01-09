import QtQuick 6.0
import QtQuick.Controls 6.0

ApplicationWindow {
    visible: true
    width: 400
    height: 300
    title: "Fedora Python Bridge"

    Column {
        anchors.centerIn: parent
        spacing: 15

        TextField {
            id: inputField
            placeholderText: "Gib deinen Namen ein..."
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Button {
            text: "An Python senden"
            anchors.horizontalCenter: parent.horizontalCenter
            onClicked: {
                // Here we call the Python function!
                backend.updateName(inputField.text)
            }
        }

        Text {
            id: resultText
            text: "Ergebnis erscheint hier"
            font.bold: true
            color: "blue"
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }

    // We listen for the signal from Python
    Connections {
        target: backend
        function onNameChanged(newName) {
            resultText.text = "Hallo " + newName
        }
    }
}