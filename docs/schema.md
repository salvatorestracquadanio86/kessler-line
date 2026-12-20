---
tipo: meta
aggiornato: 2026-12-20
---

# Come si mantiene il vault

Regole per Claude (e per chiunque scriva qui). Il vault è un **wiki mantenuto da un LLM**:
non è documentazione scritta una volta e dimenticata, ma una base di conoscenza che si
aggiorna a ogni passo del progetto.

## Struttura
- `index.md` — catalogo di tutte le pagine, con una riga di descrizione. Ogni pagina nuova va aggiunta qui.
- `log.md` — diario cronologico, si aggiunge **solo in fondo**, mai si riscrive.
- `piano.md` — piano di lavoro con checklist; si spuntano le voci completate.
- `decisions.md` — registro delle decisioni (formato fisso, vedi sotto).
- `domande-aperte.md` — ambiguità non ancora risolte.
- Cartelle tematiche: `gioco/`, `regole/`, `progressione/`, `tecnica/`, `arte/`, `progetto/`.

## Formato delle pagine
- Intestazione YAML con almeno `tipo` e `aggiornato` (data `AAAA-MM-GG`).
- Titolo `#` unico, poi sezioni brevi. Preferire tabelle ed elenchi alla prosa lunga.
- Collegamenti tra pagine con `[[nome-pagina]]` (nome del file senza `.md`). I nomi dei file sono unici in tutto il vault.
- Ogni pagina tratta **un solo argomento**. Se cresce troppo, si divide e si aggiorna l'indice.
- Lingua: italiano. Nomi di file, cartelle e identificatori di codice citati: inglese o kebab-case.

## Operazioni
| Operazione | Quando | Cosa fare |
|---|---|---|
| **Aggiornare** | Dopo ogni modifica che cambia regole, architettura, ambiente o stato | Correggere le pagine toccate, aggiornare `aggiornato`, aggiungere una voce a [[log]] |
| **Decidere** | Quando una regola è ambigua o si sceglie tra alternative | Voce in [[decisions]]; se era in [[domande-aperte]], spostarla da lì |
| **Chiudere una milestone** | Fine di ogni milestone | Spuntare in [[piano]], voce in [[log]] con "come provarlo" |
| **Controllare** | Ogni tanto o su richiesta | Cercare contraddizioni tra pagine e con `CLAUDE.md`, link rotti, pagine fuori dall'indice, informazioni superate |

## Formato di una decisione
```
## D-NNN — Titolo breve
- Data: AAAA-MM-GG
- Stato: proposta | accettata | superata da D-MMM
- Contesto: perché serviva decidere
- Decisione: cosa si è scelto
- Alternative scartate: ...
- Conseguenze: cosa cambia nel codice o nei dati
```

## Formato di una voce di log
```
## [AAAA-MM-GG] tipo | titolo
Cosa è stato fatto, file toccati, pagine del vault aggiornate.
```
Tipi: `setup`, `milestone`, `decisione`, `vault`, `ambiente`, `fix`.

## Regole di contenuto
- Il [[glossario]] è l'unica fonte dei nomi del gioco. Nessun nome o termine preso da altri giochi o franchise.
- I valori di bilanciamento qui sono **documentazione**; la fonte di verità a runtime sono i file in `data/`.
  Se cambiano in `data/`, si aggiorna anche la pagina.
