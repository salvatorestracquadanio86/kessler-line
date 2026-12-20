---
tipo: progetto
aggiornato: 2026-12-20
fonti: CLAUDE.md §9
---

# Ambito dell'MVP

## Cosa costruiamo adesso
- 2 fazioni (Concordato Solare, Clan dei Rottamai), **1 Ammiraglio ciascuna** — [[fazioni]]
- **30 carte**: 12 per fazione + 6 neutrali, in `data/cards.json` — [[carte-e-parole-chiave]]
- Battaglia completa contro un'**IA semplice "greedy"**: valuta ogni azione legale con un
  punteggio, sceglie la migliore e ripete finché ha energia — [[architettura]]
- **Settore 1** completo con boss — [[settori]]
- Livelli delle carte, talenti degli Ammiragli, salvataggio — [[progressione]]
- **Build Android installabile** (APK di debug) — [[ambiente-sviluppo]]

## Fuori dall'MVP (non implementare finché non richiesto)
PvP, acquisti, account online, pubblicità, settori 2–7, altre fazioni, modalità roguelike,
spedizioni a tempo, carta Spezzalune.

## Criterio di "fatto"
L'MVP è completo quando, su un telefono Android, si può: avviare il gioco, scegliere un
Ammiraglio, giocare le 6 missioni e il boss del Settore 1, ottenere ricompense, far salire
di livello carte e Ammiraglio, modificare il mazzo, chiudere e riaprire ritrovando i progressi.

Vedi [[piano]] per l'ordine di lavoro.
