import QtQuick 6.0
import QtQuick.Controls 6.0
import QtQuick.Layouts 6.0

ApplicationWindow {
    id: window
    width: 400
    height: 500
    visible: true
    title: "Mein Cheat-Sheet"

    // Menuleiste
    menuBar: MenuBar {
        Menu {
            title: "Datei"
            Action { text: "Öffnen..."; onTriggered: console.log("Datei öffnen") }
            Action { text: "Speichern"; onTriggered: backend.save() }
            MenuSeparator { }
            Action { text: "Beenden"; onTriggered: Qt.quit() }
        }
        Menu {
            title: "Hilfe"
            Action { text: "Über dieses Programm" }
        }
    }

    header: ToolBar {
        RowLayout {
            anchors.fill: parent
            ToolButton {
                text: "📁" // Später durch Icons ersetzen
                onClicked: console.log("Ordner öffnen")
            }
            ToolButton {
                text: "💾"
                onClicked: backend.save()
            }
            // Ein vertikaler Trenner
            Rectangle { width: 1; height: 20; color: "gray" }
            
            ToolButton {
                text: "⚙️"
                onClicked: settingsPopup.open()
            }
        }
    }

    ToolButton {
        icon.name: "document-open" // Nutzt das Standard-KDE-Icon für "Öffnen"
        onClicked: console.log("Open")
    }

    // Haupt-Layout (Spalte mit 20px Abstand)
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 15

        // 1. Eine Überschrift
        Label {
            text: "Benutzerprofil"
            font.pixelSize: 22
            font.bold: true
            Layout.alignment: Qt.AlignHCenter
        }

        // 2. Ein Eingabefeld mit Label
        Column {
            Layout.fillWidth: true
            spacing: 5
            Label { text: "Name:"; color: "gray" }
            TextField {
                id: nameInput
                width: parent.width
                placeholderText: "Vorname Nachname"
            }
        }

        // 3. Ein Schalter (Switch)
        RowLayout {
            Label { text: "Benachrichtigungen aktivieren"; Layout.fillWidth: true }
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
            text: "Speichern"
            Layout.fillWidth: true
            // Hier nutzen wir das 'backend' Objekt aus Python
            onClicked: {
                console.log("Gespeichert: " + nameInput.text)
                // backend.save(nameInput.text) 
            }
        }
    }
}