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

## Impostazioni del progetto (M0)
| Impostazione | Valore | Perché |
|---|---|---|
| Viewport | 1080×1920 | Risoluzione base verticale |
| Finestra su PC | 540×960 | Metà dimensione, per stare sullo schermo del PC |
| Stretch | `canvas_items` + `expand` | Si adatta a telefoni con proporzioni diverse senza bande nere |
| Orientamento | Portrait | Gioco verticale |
| Renderer | Mobile | Adatto ai telefoni Android |
| Texture | ETC2/ASTC | Compressione richiesta da Android |
| Input | Tocco emulato dal mouse | Su PC il mouse si comporta come un dito |

## Comandi utili
```
# Aprire l'editor sul progetto
godot --editor --path C:\SourceCode\kessler-line

# Lanciare tutti i test GUT senza grafica (opzioni in .gutconfig.json)
godot --headless --path . -s addons/gut/gut_cmdln.gd

# Simulare partite IA contro IA (da M3)
godot --headless --path . -s tools/simulate.gd -- --games=100 --seed=1
```
I percorsi esatti dell'eseguibile sono in [[ambiente-sviluppo]].
