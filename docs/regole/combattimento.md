---
tipo: regole
aggiornato: 2026-12-20
fonti: CLAUDE.md §7
---

# Navi e combattimento

## Statistiche di una nave
| Statistica | Campo | Note |
|---|---|---|
| Costo | `cost` | Energia per giocarla |
| Attacco | `attack` | Danno inflitto |
| Scudo | `shield` | Assorbe danno per primo; torna al massimo a inizio turno |
| Scafo | `hull` | A 0 la nave è distrutta |
| Gittata | `range` | 1–5, distanza massima di attacco |

Le statistiche crescono con il livello della carta (tabella in `data/`, vedi [[progressione]]).

## Danno
Il danno colpisce prima lo **Scudo**, poi lo **Scafo**. A Scafo 0 la nave è distrutta e lascia
[[rottami]]. Esempio: nave con Scudo 2 e Scafo 3 che subisce 4 danni → Scudo 0, Scafo 1.

## Azioni di una nave
- Ogni nave, una volta per turno, può **attaccare** oppure **spostarsi** in un'orbita adiacente
  (Vicina ↔ Media ↔ Lontana). Non entrambe.
- Una nave **appena schierata non può attaccare** in quel turno (salvo la parola chiave **Carica**).
- Il bersaglio **non risponde** all'attacco (niente contrattacco nell'MVP).
- Spostarsi richiede un posto libero nell'orbita di destinazione (massimo 3 per orbita).

## Distanza tra orbite
Orbite numerate: Vicina = 1, Media = 2, Lontana = 3.
Dalla propria orbita `i` all'orbita nemica `j`:

**`distanza = i + j - 1`** — si può attaccare se `distanza <= gittata`.

| Da \ verso nemico | Vicina (1) | Media (2) | Lontana (3) | Ammiraglia* |
|---|---|---|---|---|
| **Vicina (1)** | 1 | 2 | 3 | 4 |
| **Media (2)** | 2 | 3 | 4 | 5 |
| **Lontana (3)** | 3 | 4 | 5 | 6 |

\* L'**Ammiraglia nemica** è attaccabile **solo se l'orbita Vicina nemica è vuota**, a distanza `i + 3`.

### Conseguenze da tenere a mente
- Dall'orbita Lontana l'Ammiraglia nemica è a distanza 6: con gittata massima 5 è
  **irraggiungibile** da lì. Per colpire l'Ammiraglia bisogna avanzare.
- Le orbite Vicine sono più esposte (distanza 1 tra Vicina e Vicina) ma sono anche le uniche
  da cui navi a gittata 4 arrivano all'Ammiraglia.
- Tenere almeno una nave o una struttura nell'orbita Vicina protegge la propria Ammiraglia.

## Bersagli
- Restrizioni sui bersagli: **Scorta** e **Occultamento** (vedi [[carte-e-parole-chiave]]).
- Dettagli ancora aperti (strutture attaccabili? Scorta blocca anche l'Ammiraglia?): [[domande-aperte]].
