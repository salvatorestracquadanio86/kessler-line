---
tipo: regole
aggiornato: 2026-12-20
fonti: CLAUDE.md §7
---

# Battaglia: preparazione, turno, fine partita

> I numeri qui sotto sono valori di partenza. A runtime la fonte di verità è `data/`
> (file di configurazione delle regole), così si possono ritoccare senza cambiare codice.

## Preparazione
| Parametro | Valore MVP |
|---|---|
| Carte nel mazzo | 20 |
| Mano iniziale | 4 carte (chi gioca per secondo ne pesca 5) |
| Scafo dell'Ammiraglia | 30 |
| Navi massime per orbita, per lato | 3 (le strutture occupano un posto) |
| Energia massima | 10 |

Il campo: ogni lato ha tre orbite — **Vicina (1)**, **Media (2)**, **Lontana (3)** —
più la propria **Ammiraglia**. C'è poi un **campo comune** dove si accumulano i [[rottami]].

## Struttura del turno
1. **Energia:** l'energia massima sale di 1 (fino a 10) e l'energia viene ripristinata al massimo.
2. **Scudi:** gli scudi di tutte le proprie navi tornano al valore massimo.
3. **Pesca:** si pesca 1 carta. Con il mazzo vuoto l'Ammiraglia subisce danni crescenti: 1, 2, 3…
4. **Fase azioni** (in qualsiasi ordine e numero, finché le regole lo permettono):
   - giocare carte (`PlayCard`) — vedi [[carte-e-parole-chiave]]
   - attaccare (`Attack`) o spostare una nave (`Move`) — vedi [[combattimento]]
   - recuperare Rottami (`Salvage`) — vedi [[rottami]]
   - usare l'Ordine dell'Ammiraglio (`UseOrder`)
5. **Fine turno** (`EndTurn`).

## Fine partita
- Un lato **perde** quando la sua Ammiraglia arriva a 0 Scafo.
- Il motore emette un evento di fine partita con il vincitore.

## Punti da chiarire
Chi inizia, se il primo giocatore pesca al primo turno, pareggi simultanei e altro:
vedi [[domande-aperte]].

Vedi anche: [[architettura]] (azioni ed eventi), [[settori]] (modificatori del turno).
