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
