# GUI

Test after implementating the GUI in main.qml:

qmlscene-qt6 main.qml


# i18n

All texts in QML must be converted, e.g.:
text: qsTr("Speichern")

## translate

pyside6-lupdate main.qml -ts myapp_en.ts

pyside6-linguist myapp_en.ts 
Translate the text

## compile

pyside6-lrelease myapp_en.ts -qm myapp_en.qm



