---
tipo: tecnica
aggiornato: 2026-12-20
fonti: CLAUDE.md §6, §13
---

# Struttura delle cartelle

```
kessler-line/
├── CLAUDE.md              # istruzioni di progetto (fonte primaria)
├── project.godot          # file di progetto Godot
├── addons/gut/            # framework di test GUT
├── data/                  # JSON: cards, admirals, sectors, missions, regole, tabelle livelli
├── scripts/
│   ├── core/              # logica pura: state, rules, actions, effects, ai (niente Node)
│   ├── meta/              # campagna, progressione, salvataggi
│   └── ui/                # script delle scene
├── scenes/
│   ├── battle/
│   ├── campaign/
│   ├── menus/
│   └── debug/             # asset_gallery.tscn e scene di prova
├── assets/                # asset generati + fonts/ + LICENSES.md
├── art/
│   ├── style.json         # palette di fazione (usata da tutti i generatori)
│   ├── STYLE_GUIDE.md     # regole visive, da approvare prima della produzione in serie
│   ├── generators/        # script Python che producono gli asset
│   └── build_assets.py    # rigenera tutti gli asset
├── tests/                 # test GUT
├── tools/                 # simulazione e bilanciamento (simulate.gd)
└── docs/                  # questo vault
```

## Regole
- Il codice in `scripts/core/` non deve mai dipendere da `scripts/ui/` o da scene.
- Gli asset in `assets/` si rigenerano da `art/`: non si modificano a mano.
- I dati delle carte riferiscono gli asset **per id** (`"art": "ship_concord_frigate"`), mai per percorso.
- La cartella `.godot/` (cache dell'editor) non va in git.

Vedi anche: [[architettura]], [[stile-e-pipeline]].
