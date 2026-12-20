---
tipo: gioco
aggiornato: 2026-12-20
fonti: CLAUDE.md §3, §8
---

# Settori della campagna

Ogni settore applica un **modificatore** alle regole di battaglia. Nel codice i modificatori
saranno definiti in `data/sectors.json` e applicati dal motore tramite regole riutilizzabili.

| # | Settore | Modificatore | MVP |
|---|---|---|---|
| 1 | Sistema Natale | Nessuno (tutorial) | ✅ |
| 2 | Cintura di Frantumi | Un asteroide blocca un'orbita a caso ogni 3 turni | — |
| 3 | Giganti di Tempesta | Gli scudi non si ricaricano | — |
| 4 | Nebulosa Cremisi | Mano dell'avversario nascosta, compreso il costo delle sue carte | — |
| 5 | Confine delle Sfere | L'energia arriva a sbalzi (+0 / +2 alternati) | — |
| 6 | Pozzo Nero | Le navi nell'orbita Vicina subiscono 1 danno a fine turno | — |
| 7 | Nucleo Galattico | I modificatori precedenti a rotazione | — |

## Settore 1 nell'MVP
- Mappa con **6 missioni + 1 boss**, sbloccate in sequenza.
- Ogni missione ripetibile in **Normale**, **Veterano** e **Incubo** (più ricompense, modificatori più duri).
- Il **boss** ha regole uniche (ad esempio occupa tutte le orbite).
- In M5 si generano sfondo (shader con seed) e musica del settore.

## Nota per l'architettura
Anche se nell'MVP c'è solo il Settore 1, il motore deve prevedere un punto in cui i
modificatori si agganciano (inizio turno, fine turno, ricarica scudi, guadagno energia,
visibilità della mano), così i settori 2–7 si aggiungono con i dati. Vedi [[architettura]].
