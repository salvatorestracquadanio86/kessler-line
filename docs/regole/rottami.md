---
tipo: regole
aggiornato: 2026-12-20
fonti: CLAUDE.md §1, §7
---

# Rottami

La meccanica che dà il nome al gioco (vedi [[panoramica]]).

## Come nascono
- Quando una nave viene distrutta, lascia nel **campo comune** `ceil(costo / 2)` Rottami.
- Esempi: costo 1 → 1 Rottame; costo 3 → 2; costo 4 → 2; costo 7 → 4.
- Il campo è **comune**: entrambi i lati possono recuperare gli stessi Rottami,
  indipendentemente da chi possedeva la nave.

## Recupero (`Salvage`)
- **Una volta per turno**, costa **1 energia**.
- Raccoglie **fino a 3** Rottami dal campo comune.
- Ogni Rottame raccolto dà **1 energia temporanea**, usabile subito in quel turno.

Bilancio: con 3 Rottami disponibili il recupero rende +2 energia netta; con 1 solo Rottame
il bilancio è 0. Con il campo vuoto il recupero non è un'azione legale (da confermare, vedi [[domande-aperte]]).

## Perché conta
- Il **Clan dei Rottamai** costruisce la propria identità su questa meccanica (vedi [[fazioni]]).
- Distruggere navi costose crea energia che anche l'avversario può prendersi: c'è un rischio a scambiare.

Vedi anche: [[battaglia]], [[combattimento]].
