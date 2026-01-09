#!/usr/bin/env python3
import sys
import os
from PySide6.QtWidgets import QApplication, QMainWindow
from PySide6.QtUiTools import QUiLoader
from PySide6.QtCore import QFile

class MyCoolApp:
    def __init__(self):
        # 1. App-Instanz erstellen
        self.app = QApplication(sys.argv)
        
        # 2. UI Loader verwenden
        loader = QUiLoader()
        
        # Pfad zur .ui Datei (relativ zum Skript)
        ui_file_path = os.path.join(os.path.dirname(__file__), "test.ui")
        ui_file = QFile(ui_file_path)
        
        if not ui_file.open(QFile.ReadOnly):
            print(f"Fehler: Konnte {ui_file_path} nicht öffnen.")
            sys.exit(-1)
            
        # 3. Die UI laden
        self.window = loader.load(ui_file)
        ui_file.close()
        
        if not self.window:
            print(loader.errorString())
            sys.exit(-1)

        # 4. Signale verbinden (Beispiel: falls dein Button 'pushButton' heißt)
        # self.window.pushButton.clicked.connect(self.say_hello)

    def run(self):
        self.window.show()
        sys.exit(self.app.exec())

    def say_hello(self):
        print("Button wurde geklickt!")

if __name__ == "__main__":
    my_app = MyCoolApp()
    my_app.run()