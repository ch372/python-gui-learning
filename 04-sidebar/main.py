#!/usr/bin/env python3
import sys
from pathlib import Path
from PySide6.QtGui import QGuiApplication
from PySide6.QtQml import QQmlApplicationEngine
from PySide6.QtCore import QObject, Slot, Property, Signal, QTranslator

class Backend(QObject):
    # A signal that notifies QML when something has changed
    nameChanged = Signal(str)

    def __init__(self):
        super().__init__()
        self._name = "Gast"

    # A 'Slot' is a function that can be called from QML
    @Slot(str)
    def updateName(self, new_name):
        print(f"Python: Erhalte Namen {new_name}")
        self._name = new_name.upper() # We capitalize the name
        self.nameChanged.emit(self._name) # Inform QML

if __name__ == "__main__":
    app = QGuiApplication(sys.argv)

    translator = QTranslator()
    # Load english package:
    if translator.load("myapp_en.qm"):
        app.installTranslator(translator)

    engine = QQmlApplicationEngine()

    # Instantiate backend and pass to QML
    backend = Backend()
    engine.rootContext().setContextProperty("backend", backend)

    qml_file = Path(__file__).parent / "main.qml"
    engine.load(str(qml_file))

    if not engine.rootObjects():
        sys.exit(-1)
    sys.exit(app.exec())