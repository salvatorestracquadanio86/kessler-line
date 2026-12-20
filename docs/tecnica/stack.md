---
tipo: tecnica
aggiornato: 2026-12-20
fonti: CLAUDE.md §4
---

# Stack tecnico

| Area | Scelta | Note |
|---|---|---|
| Motore | **Godot 4.7.2** | Decisione [[decisions]] D-001 (CLAUDE.md dice "ultima 4.x stabile") |
| Linguaggio | **GDScript** con tipizzazione statica | Versione standard di Godot, non .NET |
| Piattaforma | Android, **verticale**, base **1080×1920**, touch | Su PC si prova in finestra ridotta |
| Test | **GUT 9.7.1** (Godot Unit Test) | Plugin in `addons/gut/`, test in `tests/` |
| Dati | JSON in `data/` | Carte, Ammiragli, settori, missioni, regole, tabelle livelli |
| Salvataggi | JSON in `user://save.json` | Con campo `version` |
| Traduzioni | `.csv` di Godot | Testi in italiano, inglese in futuro |
| Versioni | git, un commit per ogni passo completato | Remote su GitHub |
| Asset | Script Python in `art/generators/` + shader Godot | Vedi [[stile-e-pipeline]] |
| Android | JDK 17 + Android SDK | Vedi [[ambiente-sviluppo]] |

## Comandi utili (da completare in M0)
```
# Aprire l'editor sul progetto
godot --editor --path C:\SourceCode\kessler-line

# Lanciare tutti i test GUT senza grafica
godot --headless --path . -s addons/gut/gut_cmdln.gd -gdir=res://tests -gexit

# Simulare partite IA contro IA (da M3)
godot --headless --path . -s tools/simulate.gd -- --games=100 --seed=1
```
I percorsi esatti dell'eseguibile sono in [[ambiente-sviluppo]].
