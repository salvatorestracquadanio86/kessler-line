---
tipo: arte
aggiornato: 2026-12-20
fonti: CLAUDE.md §13
---

# Stile visivo e pipeline degli asset

Non ci sono artisti: **tutti gli asset sono prodotti con codice**, in modo riproducibile.
Ogni asset deve poter essere rigenerato da uno script.

## Stile "neon tattico"
- Grafica vettoriale piatta su fondo spaziale scuro, linee luminose (glow), silhouette nette.
- Riferimenti generici: schermi radar, ologrammi, plance di comando. Niente illustrazioni pittoriche.

## Palette (in `art/style.json`)
| Gruppo | Colori | Forme |
|---|---|---|
| Concordato Solare | Blu e bianco | Squadrate, simmetriche |
| Clan dei Rottamai | Arancio e ruggine | Asimmetriche, pezzi saldati |
| Neutrali | Grigio e verde acqua | — |
| Sfondo e UI | Blu notte; ciano per le evidenziazioni; rosso per i danni; oro per i leggendari | — |

Prima di produrre asset in serie: scrivere `art/STYLE_GUIDE.md` (palette, spessori di linea,
griglia, regole per le silhouette) e far approvare 2–3 esempi.

## Tecniche
| Asset | Tecnica |
|---|---|
| Navi e strutture | SVG generati da script Python in `art/generators/` (parametri: scafo, ali, armi, motori + palette) |
| Illustrazioni delle carte | Composizione SVG: nave su sfondo di settore + elementi grafici della fazione |
| Cornici, icone, UI | SVG, un file per elemento |
| Pianeti, stelle, nebulose | Shader Godot (`.gdshader`) procedurali con seed |
| Esplosioni, laser, scudi, rottami | Shader e `GPUParticles2D` |
| Effetti sonori | Python + numpy, sintesi di WAV |
| Musica | Tracce ambient procedurali in Python, esportate in OGG, una per settore |
| Font | Solo OFL, in `assets/fonts/` con la licenza |

## Pipeline
- Script in `art/generators/`, output in `assets/`. Un comando rigenera tutto: `python art/build_assets.py`.
- **Controllo visivo:** convertire un campione in PNG e guardarlo (silhouette riconoscibile a 128 px,
  contrasto sufficiente). Per la conversione SVG → PNG si usa Godot in modalità headless
  (nessuna libreria grafica extra da installare).
- Scena `scenes/debug/asset_gallery.tscn` per vedere tutti gli asset insieme.
- I dati delle carte riferiscono gli asset **per id**, mai per percorso.

## Quando
| Milestone | Asset |
|---|---|
| M0 | `art/style.json` e `art/STYLE_GUIDE.md` (bozza) |
| M4 | Asset delle 30 carte e della UI di battaglia |
| M5 | Sfondi e musica del Settore 1 |

Dipendenze Python: vedi [[ambiente-sviluppo]].
