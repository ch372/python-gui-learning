import QtQuick 6.0
import QtQuick.Controls 6.0
import QtQuick.Layouts 6.0

ApplicationWindow {
    id: window
    width: 400
    height: 500
    visible: true
    title: qsTr("Mein Cheat-Sheet")

    RowLayout {
        anchors.fill: parent
        spacing: 0

        // Die Sidebar
        Rectangle {
            width: 60
            Layout.fillHeight: true
            color: "#2c3e50"

            Column {
                anchors.horizontalCenter: parent.horizontalCenter
                y: 20
                spacing: 20
                ToolButton { text: "🏠"; icon.color: "white" }
                ToolButton { text: "🔍"; icon.color: "white" }
                ToolButton { text: "📊"; icon.color: "white" }
            }
        }

        // Hauptinhalt
        StackLayout {
            Layout.fillWidth: true

            // Haupt-Layout (Spalte mit 20px Abstand)
            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 20
                spacing: 15

                // 1. Eine Überschrift
                Label {
                    text: qsTr("Benutzerprofil")
                    font.pixelSize: 22
                    font.bold: true
                    Layout.alignment: Qt.AlignHCenter
                }

                // 2. Ein Eingabefeld mit Label
                Column {
                    Layout.fillWidth: true
                    spacing: 5
                    Label { text: qsTr("Name:"); color: "gray" }
                    TextField {
                        id: nameInput
                        width: parent.width
                        placeholderText: qsTr("Vorname Nachname")
                    }
                }

                // 3. Ein Schalter (Switch)
                RowLayout {
                    Label { text: qsTr("Benachrichtigungen aktivieren"); Layout.fillWidth: true }
                    Switch { id: notifySwitch; checked: true }
                }

                // 4. Ein Fortschrittsbalken
                ProgressBar {
                    Layout.fillWidth: true
                    value: 0.5 // 50%
                }

                // Flexibler Platzhalter (schiebt den Button nach unten)
                Item { Layout.fillHeight: true }

                // 5. Ein Button mit Aktion
                Button {
                    text: qsTr("Speichern")
                    Layout.fillWidth: true
                    // Hier nutzen wir das 'backend' Objekt aus Python
                    onClicked: {
                        console.log("Gespeichert: " + nameInput.text)
                        // backend.save(nameInput.text) 
                    }
                }
            }
        } // StackLayout
    } // RowLayout
} // ApplicationWindow
