---
tipo: tecnica
aggiornato: 2026-12-20
fonti: CLAUDE.md §5
---

# Architettura

## Le 5 regole chiave
1. **Logica separata dalla grafica.** `scripts/core/` contiene solo codice puro: nessun `Node`,
   nessuna scena. Stato della partita, regole, azioni, IA. La UI **legge** lo stato e **invia azioni**;
   non modifica mai lo stato direttamente.
2. **Azioni come comandi.** Ogni mossa è un oggetto azione validato e applicato dal motore.
   Il motore emette **eventi** che la UI usa per le animazioni.
3. **Determinismo.** Un unico generatore di numeri casuali (RNG) con seed per partita:
   stessa seed + stesse azioni = stessa partita. Serve per test, replay e debug.
4. **Dati prima del codice.** Carte, Ammiragli, missioni e settori si definiscono in JSON.
   Gli effetti delle carte si compongono da pochi effetti riutilizzabili.
5. **Motore headless.** Una partita IA contro IA deve girare da riga di comando, senza grafica.

## Flusso di una mossa
```
UI (scripts/ui)                  Motore (scripts/core)
   |  crea azione (es. Attack)        |
   |--------------------------------->|  validate(state, action) -> ok / motivo del rifiuto
   |                                  |  apply(state, action)    -> nuovo stato
   |<---------------------------------|  lista di eventi (damage_dealt, ship_destroyed, ...)
   |  anima gli eventi, ridisegna     |
```
La UI non calcola mai le regole: chiede al motore quali azioni sono legali
(serve anche all'IA e a evidenziare le mosse possibili sullo schermo).

## Azioni
| Azione | Significato |
|---|---|
| `PlayCard` | Giocare una carta dalla mano (con orbita e bersaglio se servono) |
| `Attack` | Una nave attacca una nave, una struttura o l'Ammiraglia nemica |
| `Move` | Una nave si sposta in un'orbita adiacente |
| `Salvage` | Recupero dei Rottami |
| `UseOrder` | Uso dell'Ordine dell'Ammiraglio |
| `EndTurn` | Fine del turno |

## Eventi (elenco iniziale, si completa in M1)
`turn_started`, `card_drawn`, `card_played`, `ship_deployed`, `ship_moved`, `damage_dealt`,
`shield_absorbed`, `ship_destroyed`, `scrap_created`, `scrap_salvaged`, `energy_changed`,
`order_used`, `fatigue_damage`, `game_over`.

## Moduli previsti in `scripts/core/`
| Modulo | Responsabilità |
|---|---|
| `game_state` | Stato completo e serializzabile della partita |
| `rules` | Configurazione delle regole caricata da `data/` (energia, mano, limiti) |
| `actions` | Classi delle azioni |
| `engine` | Valida e applica le azioni, produce eventi, elenca le azioni legali |
| `effects` | Effetti riutilizzabili delle carte |
| `rng` | RNG deterministico con seed |
| `ai` | IA greedy |

## Punti di estensione
I modificatori dei [[settori]] e i talenti ([[progressione]]) si agganciano a momenti precisi
del motore (inizio e fine turno, ricarica scudi, guadagno energia, visibilità della mano).
Questi agganci vanno previsti in M1 anche se nell'MVP sono quasi vuoti.

Vedi anche: [[struttura-cartelle]], [[concetti-godot]].
