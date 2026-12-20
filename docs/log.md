---
tipo: log
aggiornato: 2026-12-20
---

# Log del progetto

Diario cronologico. Si aggiunge solo in fondo. Formato in [[schema]].

## [2026-12-20] setup | Repository clonato
Clonato `https://github.com/salvatorestracquadanio86/kessler-line.git` in `C:\SourceCode\kessler-line`
(repository vuoto, branch `main`). Copiato `CLAUDE.md` dalla cartella Download.

## [2026-12-20] vault | Creazione del vault
Creato il vault in `docs/` con indice, schema, log, piano, decisioni, domande aperte
e le pagine su gioco, regole, progressione, tecnica e arte, ricavate da `CLAUDE.md`.

## [2026-12-20] decisione | Versione di Godot
Scelto Godot 4.7.2 invece di 4.8 per compatibilità con GUT. Vedi [[decisions]] D-001.

## [2026-12-20] ambiente | Installazione degli strumenti
Installati in `C:\SourceCode\_tools\`: Godot 4.7.2 self-contained con i soli template Android,
JDK Temurin 17.0.21.1, Android SDK (platform-tools 37.0.3, build-tools 35.0.1, android-35).
Accettate le licenze dell'Android SDK. Configurati i percorsi Android nell'editor, keystore di debug generata.
Python: `numpy` 2.5.2 e `soundfile` 0.14.0. GUT 9.7.1 copiato in `addons/gut/`.
Verifiche: test GUT di prova verdi in headless, conversione SVG → PNG funzionante, OGG supportato.
Occupazione: 1,3 GB; spazio libero su C: 55,3 GB. Dettagli in [[ambiente-sviluppo]].
Nota: `sdkmanager` è deprecato; si usa `cmdline-tools\latest\bin\android.exe sdk install <pacchetto>`
(nomi dei pacchetti con `/`, es. `build-tools/35.0.1`).

## [2026-12-20] setup | Primo commit
Commit `b917d77` (CLAUDE.md, vault, GUT, `.gitignore`) e `c50d9b3` (`.gitattributes`, fine riga LF).
Push non riuscito: in questo terminale non c'è un login a GitHub. Da fare a mano (vedi [[ambiente-sviluppo]]).

## [2026-12-20] milestone | M0 — Setup completato
- `project.godot`: "Kessler Line", 1080×1920 verticale (finestra su PC 540×960), stretch `canvas_items`/`expand`,
  renderer Mobile, compressione texture ETC2/ASTC per Android, tocco emulato dal mouse,
  sfondo blu notte, plugin GUT abilitato.
- `scenes/main.tscn` vuota (un `Control` a schermo intero).
- Cartelle del capitolo 6 con `.gitkeep`; `.gdignore` in `docs/` e `art/generators/`.
- `art/style.json` (palette UI e fazioni, spessori di linea) e bozza `art/STYLE_GUIDE.md`.
- `assets/LICENSES.md`, `.gutconfig.json`.
- Test `tests/test_project_setup.gd`: risoluzione e orientamento, caricamento della scena principale,
  completezza della palette, contrasto del testo ≥ 4,5:1. **4/4 verdi.**
- Verifica visiva: avvio reale della scena, fotogramma 540×960 blu notte.

**Come provarla**
1. Editor: `C:\SourceCode\_tools\godot\Godot_v4.7.2-stable_win64.exe`, poi *Importa* → `C:\SourceCode\kessler-line\project.godot`.
   Premi **F5**: si apre una finestra verticale blu notte, vuota. Nel pannello in basso c'è la scheda **GUT**: *Run All* → 4 test verdi.
2. Terminale: comando dei test in [[ambiente-sviluppo]].
