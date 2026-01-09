#!/usr/bin/env python3
import sys
from pathlib import Path
from PySide6.QtGui import QGuiApplication
from PySide6.QtQml import QQmlApplicationEngine

def main():
    # Bei QML nutzt man QGuiApplication (leichter als QApplication)
    app = QGuiApplication(sys.argv)
    
    # Die Engine ist das Herzstück, das QML liest und ausführt
    engine = QQmlApplicationEngine()

    # Pfad zur QML-Datei definieren
    qml_file = Path(__file__).parent / "main.qml"

    # Datei laden
    engine.load(str(qml_file))

    # Prüfen, ob das Laden erfolgreich war (z.B. Syntaxfehler im QML)
    if not engine.rootObjects():
        sys.exit(-1)

    sys.exit(app.exec())

if __name__ == "__main__":
    main()