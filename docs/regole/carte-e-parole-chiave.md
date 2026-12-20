---
tipo: regole
aggiornato: 2026-12-20
fonti: CLAUDE.md §5, §7
---

# Carte, parole chiave, Ordine dell'Ammiraglio

## Tipi di carta
| Tipo | Codice | Comportamento |
|---|---|---|
| Nave | `ship` | Si schiera in un'orbita propria; attacca o si sposta |
| Tattica | `tactic` | Effetto immediato, poi scartata |
| Struttura | `structure` | Occupa un posto in un'orbita, **non attacca**, ha effetti passivi |
| Tecnologia | `tech` | Bonus permanente per tutta la partita |

## Effetti riutilizzabili
Gli effetti delle carte si costruiscono combinando un piccolo insieme di effetti base,
definiti nei dati (`data/cards.json`) e non nel codice di ogni carta:

`deal_damage`, `heal_hull`, `add_shield`, `draw`, `gain_energy`, `spawn_ship`, `move_ship`, …

L'elenco completo e i parametri di ciascun effetto si fissano in M2. Vedi [[architettura]].

## Parole chiave MVP
| Parola chiave | Codice | Regola |
|---|---|---|
| **Carica** | `charge` | Può attaccare nel turno in cui viene schierata |
| **Scorta** | `escort` | Le navi nemiche devono colpire prima le navi con Scorta raggiungibili |
| **Occultamento** | `cloak` | Non può essere bersagliata finché non attacca per la prima volta |
| **Raffica (tipo)** | `barrage` | Dopo aver distrutto una nave del tipo indicato, può attaccare di nuovo |
| **Ultimo segnale** | `last_signal` | Effetto che si attiva quando la nave viene distrutta |

Punti aperti (classi di nave per Raffica, Occultamento contro effetti ad area, Scorta e
Ammiraglia): vedi [[domande-aperte]].

## Ordine dell'Ammiraglio
- Abilità attiva dell'Ammiraglio scelto, definita in `data/admirals.json`.
- Costa **2 energia**, utilizzabile **una volta per turno**.
- L'effetto usa gli stessi effetti riutilizzabili delle carte.

Vedi anche: [[battaglia]], [[combattimento]], [[progressione]] (livelli delle carte).
