---
tipo: decisioni
aggiornato: 2026-12-20
---

# Registro delle decisioni

Formato e regole in [[schema]]. Le ambiguità non ancora decise stanno in [[domande-aperte]].

## D-001 — Godot 4.7.2 invece di 4.8
- Data: 2026-12-20
- Stato: accettata (da rivedere quando GUT supporterà la 4.8)
- Contesto: `CLAUDE.md` chiede "l'ultima versione stabile 4.x". La 4.8 è uscita il 2026-12-10,
  ma GUT supporta ufficialmente fino alla 4.7.x (GUT 9.7.1, ramo `godot_4_7`). La 4.7 ha già
  cambiato il controllo dei tipi in modo incompatibile con le versioni precedenti di GUT.
- Decisione: Godot **4.7.2-stable** + GUT **9.7.1**.
- Alternative scartate: Godot 4.8 con una versione di GUT non ufficiale (rischio di test che falliscono per colpa del framework).
- Conseguenze: aggiornare a 4.8 è semplice (aprire il progetto con la nuova versione); lo faremo quando esce GUT compatibile.

## D-002 — Il vault vive in `docs/`
- Data: 2026-12-20
- Stato: accettata
- Contesto: serviva una base di conoscenza in stile wiki; `CLAUDE.md` cita già `docs/decisions.md`.
- Decisione: il vault è la cartella `docs/` del repository, versionata con git e apribile con Obsidian.
- Conseguenze: questo file è il `docs/decisions.md` richiesto da `CLAUDE.md`.

## D-003 — Strumenti portabili in `C:\SourceCode\_tools`
- Data: 2026-12-20
- Stato: accettata
- Contesto: lo spazio disco è limitato (~50 GB) e conviene poter rimuovere tutto facilmente.
- Decisione: Godot (in modalità self-contained), JDK 17 e Android SDK installati come cartelle
  portabili in `C:\SourceCode\_tools\`, fuori dal repository. Il JDK 19 già presente in `C:\Java` non viene toccato.
- Conseguenze: percorsi documentati in [[ambiente-sviluppo]]; per disinstallare basta cancellare la cartella.

## D-004 — Export Android senza build Gradle (niente NDK/CMake)
- Data: 2026-12-20
- Stato: accettata
- Contesto: NDK e CMake (~2,5 GB) servono solo per la "build Gradle" di Godot (plugin Android nativi).
  Per un APK di debug standard bastano JDK, build-tools, platform-tools e gli export template.
- Decisione: non installare NDK e CMake finché non servono.
- Conseguenze: se in futuro servono plugin Android, si installano con `sdkmanager`.

## D-005 — Conversione SVG → PNG con Godot headless
- Data: 2026-12-20
- Stato: accettata
- Contesto: per controllare gli asset generati bisogna convertire gli SVG in PNG. Le librerie Python
  per farlo su Windows (es. cairo) richiedono DLL esterne.
- Decisione: usare Godot in modalità headless, che sa già leggere gli SVG e salvare PNG.
- Conseguenze: le dipendenze Python si limitano a `numpy` e `soundfile`.
