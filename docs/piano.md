---
tipo: piano
aggiornato: 2026-12-20
fonti: CLAUDE.md §10
---

# Piano di lavoro

Una milestone alla volta. Alla fine di ognuna: **test verdi → commit → riepilogo con
"come provarla" → aggiornamento del vault** (voce in [[log]], spunte qui).
Prima di iniziare una milestone, Claude propone il dettaglio e aspetta la conferma.

Legenda: `[ ]` da fare · `[x]` fatto · `[~]` in corso

---

## Fase 0 — Ambiente e documentazione
- [x] Clonare il repository
- [x] Copiare `CLAUDE.md` nel progetto
- [x] Creare il vault `docs/` (indice, schema, log, regole, tecnica, decisioni, domande aperte)
- [x] Installare Godot 4.7.2 (self-contained) in `C:\SourceCode\_tools\godot`
- [x] Installare gli export template di Godot (solo Android)
- [x] Installare JDK 17 in `C:\SourceCode\_tools\jdk17`
- [x] Installare Android SDK (cmdline-tools, platform-tools, build-tools 35.0.1, platform 35)
- [x] Configurare i percorsi JDK e SDK nelle impostazioni dell'editor
- [x] Installare le dipendenze Python (`numpy`, `soundfile`)
- [x] Scaricare GUT 9.7.1 in `addons/gut`
- [x] Verificare che tutto funzioni e registrare l'uso del disco in [[ambiente-sviluppo]]
- [x] Primo commit (vault + `CLAUDE.md` + GUT)
- [ ] **Push su GitHub** — serve il login dello sviluppatore (vedi [[ambiente-sviluppo]])

## M0 — Setup del progetto ✅
- [x] `project.godot`: 1080×1920, verticale, touch, renderer Mobile, scena principale vuota
- [x] Struttura delle cartelle ([[struttura-cartelle]]) con `assets/LICENSES.md`
- [x] GUT in `addons/gut`, abilitato, `.gutconfig.json`, test che passano da riga di comando
- [x] `.gitignore` e `.gitattributes` (fine riga LF)
- [x] `art/style.json` (palette) e bozza di `art/STYLE_GUIDE.md`
- [x] Commit
- [ ] Approvazione dello style guide (con 2–3 esempi, prima della produzione in serie in M4)
- **Come provarla:** vedi la voce M0 in [[log]].

## M1 — Motore di battaglia
- [ ] Chiudere le domande Q-01…Q-16 ([[domande-aperte]]) e registrarle in [[decisions]]
- [ ] `data/rules.json` con i valori del capitolo 7
- [ ] RNG deterministico con seed
- [ ] Stato della partita (lati, Ammiraglie, orbite, mano, mazzo, energia, Rottami)
- [ ] Azioni `PlayCard`, `Attack`, `Move`, `Salvage`, `UseOrder`, `EndTurn` con validazione
- [ ] Elenco delle azioni legali
- [ ] Eventi del motore
- [ ] Parole chiave: Carica, Scorta, Occultamento, Raffica, Ultimo segnale
- [ ] Fine partita
- [ ] Test GUT per ogni regola: distanza, scudi, rottami, parole chiave, fatica, fine partita, determinismo
- **Come provarla:** comando dei test GUT, tutti verdi.

## M2 — Dati delle carte
- [ ] Caricamento JSON con **validazione** all'avvio (errore chiaro con file, carta e campo)
- [ ] Sistema di effetti riutilizzabili
- [ ] `data/cards.json` con le 30 carte MVP (12 + 12 + 6), con id degli asset
- [ ] `data/admirals.json` con i 2 Ammiragli e i loro Ordini
- [ ] Tabella dei livelli delle carte
- [ ] Nomi delle carte aggiunti al [[glossario]]; testi nel `.csv` di traduzione
- [ ] Test: ogni carta si gioca senza errori; JSON sbagliati producono errori chiari
- **Come provarla:** test GUT; modificare un JSON per sbagliarlo e vedere il messaggio d'errore.

## M3 — IA e simulatore
- [ ] IA greedy (punteggio per ogni azione legale, sceglie la migliore, ripete)
- [ ] `tools/simulate.gd`: N partite IA contro IA, headless
- [ ] Statistiche: % vittorie per fazione, durata media, carte più giocate
- [ ] Prima passata di bilanciamento sui dati
- **Come provarla:** comando di simulazione con 100 partite e lettura delle statistiche.

## M4 — UI di battaglia e primi asset
- [ ] `art/STYLE_GUIDE.md` definitivo + 2–3 esempi approvati
- [ ] Generatori SVG di navi e strutture; asset delle 30 carte; cornici e icone
- [ ] `python art/build_assets.py` e scena `scenes/debug/asset_gallery.tscn`
- [ ] Campo con tre orbite per lato, mano in basso, carte trascinabili
- [ ] Frecce per gli attacchi, indicatori di energia, Scafo e Rottami
- [ ] Animazioni semplici guidate dagli eventi (shader ed effetti per laser, scudi, esplosioni)
- [ ] Effetti sonori sintetizzati
- [ ] Font OFL in `assets/fonts/` + `assets/LICENSES.md`
- **Come provarla:** aprire la scena di battaglia e giocare una partita completa contro l'IA.

## M5 — Campagna
- [ ] `data/sectors.json` e `data/missions.json` del Settore 1 (6 missioni + boss)
- [ ] Mappa del settore, schermata pre-missione, schermata ricompense
- [ ] Boss con regole uniche
- [ ] Difficoltà Normale / Veterano / Incubo
- [ ] Salvataggio `user://save.json` con `version`
- [ ] Sfondo con shader e musica del Settore 1
- **Come provarla:** giocare la prima missione, chiudere, riaprire e trovare il progresso.

## M6 — Progressione
- [ ] Livelli delle carte (copie + Ferrolega)
- [ ] Editor del mazzo
- [ ] Esperienza e talenti degli Ammiragli (3 rami × 3 talenti)
- **Come provarla:** vincere una missione, far salire di livello una carta, modificare il mazzo, spendere un punto talento.

## M7 — Android
- [ ] Preset di export Android, keystore di debug
- [ ] APK di debug installato su dispositivo
- [ ] Controlli touch rifiniti
- [ ] Tasto indietro e pausa dell'app (salvataggio quando l'app va in background)
- **Come provarla:** installare l'APK sul telefono e giocare.

---
Riferimenti: [[mvp]], [[architettura]], [[stile-e-pipeline]].
