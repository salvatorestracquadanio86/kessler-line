---
tipo: progressione
aggiornato: 2026-12-20
fonti: CLAUDE.md §8
---

# Progressione

Tutto ciò che sta **fuori** dalla singola battaglia. Il codice sta in `scripts/meta/`.

## Livelli delle carte
- Ogni carta ha un livello da **1 a 10**.
- Si sale usando **copie della carta + Ferrolega**.
- Ogni livello aumenta le statistiche secondo una **tabella in `data/`**.
- In battaglia il livello è mostrato sulla carta.

## Ammiragli e talenti
- Gli Ammiragli guadagnano **esperienza** dalle vittorie; ogni livello dà **1 punto talento**.
- MVP: un albero con **3 rami** — **Assalto**, **Difesa**, **Logistica** — da **3 talenti** ciascuno.
- Ogni Ammiraglio ha un **Ordine** (vedi [[carte-e-parole-chiave]]).

## Campagna
- Mappa del **Settore 1** con **6 missioni + 1 boss**, sbloccate in sequenza (vedi [[settori]]).
- Difficoltà ripetibili: **Normale**, **Veterano**, **Incubo** (più ricompense, modificatori più duri).
- Missioni definite in `data/missions.json`.

## Ricompense
Ferrolega, Quarzo Vivo, Elio-3, copie di carte, esperienza dell'Ammiraglio.

## Salvataggi
- JSON in `user://save.json` (vedi [[concetti-godot]] per il significato di `user://`).
- Campo `version` obbligatorio, per migrare i salvataggi quando il formato cambia.

## Editor del mazzo
Previsto in M6: scegliere 20 carte tra quelle possedute, nel rispetto della fazione dell'Ammiraglio.
Le regole precise del mazzo (copie massime, neutrali ammessi) si fissano in M6: vedi [[domande-aperte]].
