# Phase 1 – Foundation

## Umfang

- Godot-4-Projekt und modulare GDScript-Struktur
- Begehbare Laborumgebung mit Wänden, Böden, Kollisionen, Licht, Nebel und Requisiten
- First-Person-Kamera, WASD, Sprint, Springen und MausLook
- Taschenlampe und interaktive Laborakten
- HUD, Dokumentenansicht und Optionenmenü
- PC- und Touch-Steuerung
- Grafikprofile, Lautstärke und Mausempfindlichkeit
- Eigene prozedural erzeugte Ambient- und UI-Audios

## Verifizierte Checks

Ausgeführt mit Godot `4.3.stable.official.77dcf97d8`:

```text
godot --headless --path . --import
godot --headless --path . --script res://tests/test_phase1.gd
```

Testergebnis:

```text
PHASE1_TEST_FAILURES=0
PHASE1_TEST_OK
```

Der Test instanziiert die echte Hauptszene und prüft Spieler, Labor, HUD, Input-Actions, Taschenlampe, Touch-Bewegung, Dokumente und Optionsmenü.

## Builds

- Windows: Release-Export mit `Experiment09.exe` erfolgreich erzeugt; PE32+-x86-64, PCK eingebettet.
- Android: nicht gebaut; Java/Android SDK/NDK fehlen in der Umgebung.
- iOS: nicht gebaut; macOS/Xcode wird für einen iOS-Export benötigt.

Der Windows-Exe wurde in der Linux-Sandbox exportiert, aber nicht unter Windows ausgeführt. Eine Geräteprüfung der Touch-Steuerung steht ebenfalls noch aus.

## Bekannte Grenzen

- Waffen, Gegner-KI, Bosskämpfe, Inventar und vollständige Story sind noch nicht Teil dieser Phase.
- Laborgeometrie und Audios sind bewusst einfache Platzhalter für die Foundation.
- Mobile Exportkonfiguration ist angelegt, aber nicht durch einen APK-Build verifiziert.

## Nächste Phase

Phase 2 – Spielersteuerung vertiefen und erste interaktive Systeme ergänzen, anschließend Tests und Export wiederholen.
