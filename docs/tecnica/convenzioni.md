---
tipo: tecnica
aggiornato: 2026-12-20
fonti: CLAUDE.md §2, §4, §11, §12
---

# Convenzioni

## Codice
- Codice, nomi di file e identificatori in **inglese**.
- GDScript **tipizzato**: `var hp: int`, `func attack(target: Ship) -> void`.
- `snake_case` per file, funzioni e variabili; `PascalCase` per le classi (`class_name`).
- **Niente numeri magici**: le costanti di bilanciamento stanno in `data/`.
- Funzioni brevi; ogni regola complessa ha un test GUT.

## Testi di gioco
- In **italiano**, tramite file di traduzione `.csv` di Godot (chiavi in inglese, es. `CARD_FRIGATE_NAME`).
- Nessun testo visibile scritto direttamente nel codice o nelle scene.

## Copyright
- Mai nomi, termini, loghi o asset di altri giochi o franchise, né citazioni di altri giochi
  nel codice, nei commenti, nei testi o nei file dello store.
- Nomi nuovi: originali, aggiunti al [[glossario]].
- Asset esterni (solo font, di norma) solo con licenza OFL/CC0, documentati in `assets/LICENSES.md`.

## Git
- Un commit per ogni passo completato e funzionante, con test che passano.
- Messaggi di commit in inglese, brevi e descrittivi.

## Modo di lavorare
- Prima di modifiche grandi: piano breve e attesa della conferma.
- Regola ambigua: scegliere l'opzione più semplice, segnalarlo e annotarlo in [[decisions]].
- Concetto nuovo di Godot: spiegarlo in due righe (e aggiungerlo a [[concetti-godot]]).
- Fine milestone: test verdi, commit, riepilogo e istruzioni precise per provarla.
- Aggiornare il vault secondo [[schema]].
