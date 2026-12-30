# EXPERIMENT 09

3D-Horror-Action-Survival-Spiel in Godot 4 mit gemeinsamer Codebasis für PC und mobile Geräte.

## Aktueller Stand

- Phase 1 – Foundation: implementiert
- Geplante Zielversion: v0.1.0
- Engine: Godot 4.3, GDScript

Phase 1 enthält eine begehbare, prozedural erzeugte Laborumgebung mit Kollisionen, First-Person-Kamera, Bewegung, Sprinten, Springen, Taschenlampe, interaktiven Laborakten, HUD, Touch-Steuerung sowie Grafik-, Audio- und Mausempfindlichkeitseinstellungen. Die Audios und Grafiken sind eigene, einfache Projektassets.

## Steuerung (PC)

- WASD oder Pfeiltasten: Bewegung
- Maus: Kamera
- Shift: Sprint
- Leertaste: Springen
- E: Interaktion
- F: Taschenlampe
- Esc: Optionen/Pause

## Mobile Steuerung

Auf Touch-Geräten werden ein virtueller Joystick links, Wischen zum Umsehen sowie Buttons für Sprint, Springen, Interaktion und Taschenlampe angezeigt. Die Touch-Steuerung kann auch über das Optionsmenü ein- oder ausgeblendet werden.

## Projektstruktur

- `scenes/`: Hauptszene und Spielerszene
- `scripts/`: Steuerung, Labor, HUD, Touch und Audio
- `assets/`: eigene Audiodateien und Icon
- `tests/`: automatisierter Phase-1-Smoke-Test
- `docs/PHASE_01.md`: Testergebnisse und bekannte Grenzen

## Testen

```bash
godot --headless --path . --import
godot --headless --path . --script res://tests/test_phase1.gd
```

Erwartetes Ergebnis: `PHASE1_TEST_OK`.

## Export

```bash
godot --headless --path . --export-release "Windows Desktop" builds/windows/Experiment09.exe
godot --headless --path . --export-release "Android" builds/android/Experiment09.apk
```

Der Windows-Export verwendet eine eingebettete PCK und benötigt keine Godot-Editor-Installation auf dem Zielsystem. Android und iOS wurden in dieser Linux-Umgebung nicht gebaut, weil die jeweilige mobile Build-Umgebung nicht verfügbar ist.
