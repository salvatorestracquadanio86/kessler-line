---
tipo: decisioni
aggiornato: 2026-12-20
---

# Domande aperte

Ambiguità trovate in `CLAUDE.md`. Per ognuna c'è una **proposta** (l'opzione più semplice).
Quando una viene decisa (al più tardi nella milestone indicata), si sposta in [[decisions]].

## Battaglia — da chiudere in M1
| # | Domanda | Proposta |
|---|---|---|
| Q-01 | Chi gioca per primo? | Estratto con l'RNG della partita (in campagna: sempre il giocatore, per semplicità del tutorial) |
| Q-02 | Il primo giocatore pesca al suo primo turno? | Sì: tutti pescano a ogni turno; il secondo ha già il vantaggio della carta in più |
| Q-03 | Una nave appena schierata può **spostarsi**? | No: appena schierata non fa né attacco né spostamento (Carica consente solo l'attacco) |
| Q-04 | Le **strutture** possono essere attaccate? | Sì: hanno Scafo (e magari Scudo) e contano come bersagli nella loro orbita |
| Q-05 | Le strutture nell'orbita Vicina proteggono l'Ammiraglia? | Sì: l'orbita Vicina è "vuota" solo se non contiene né navi né strutture |
| Q-06 | **Scorta** impedisce anche di attaccare l'Ammiraglia? | Sì: se c'è una nave con Scorta raggiungibile, va colpita prima di qualsiasi altro bersaglio |
| Q-07 | **Occultamento** protegge da tattiche ed effetti ad area? | Protegge da tutto ciò che sceglie un bersaglio; gli effetti ad area la colpiscono |
| Q-08 | **Raffica**: quanti attacchi extra? | Un attacco extra per ogni distruzione valida, senza limite |
| Q-09 | Quali sono i "tipi" di nave per Raffica? | Introdurre le classi **Caccia, Corvetta, Fregata, Incrociatore, Corazzata** (da aggiungere al [[glossario]]) |
| Q-10 | L'energia temporanea dai Rottami può superare 10? | Sì, è temporanea e si perde a fine turno |
| Q-11 | Recuperare con il campo vuoto è legale? | No, serve almeno 1 Rottame nel campo |
| Q-12 | Il danno da mazzo vuoto è per giocatore o globale? | Per giocatore: ogni lato ha il suo contatore |
| Q-13 | Entrambe le Ammiraglie a 0 nello stesso momento? | Vince chi **non** sta giocando il turno (chi provoca il pareggio perde) — oppure pareggio, da scegliere |
| Q-14 | Limite di carte in mano? | Nessun limite nell'MVP (oppure 10, scartando l'eccedenza) |
| Q-15 | L'Ammiraglia ha uno Scudo? | No, solo 30 Scafo |
| Q-16 | Le Tecnologie occupano un posto in orbita? | No, restano in un'area propria fuori dalle orbite |

## Progressione — da chiudere in M5/M6
| # | Domanda | Proposta |
|---|---|---|
| Q-20 | Regole del mazzo: copie massime per carta? | Massimo 2 copie per carta, solo carte della propria fazione + neutrali |
| Q-21 | Quante copie e quanta Ferrolega per livello? | Tabella crescente in `data/`, valori da bilanciare in M6 |
| Q-22 | Come cambiano i modificatori tra Normale, Veterano e Incubo? | Veterano: nemico con +1 energia iniziale; Incubo: anche +20% Scafo alle navi nemiche |

## Tecnica
| # | Domanda | Proposta |
|---|---|---|
| Q-30 | Formato del file delle regole | `data/rules.json` con tutti i valori del capitolo 7 |
