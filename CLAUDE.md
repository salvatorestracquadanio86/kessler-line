# Kessler Line — Istruzioni di progetto

Questo file descrive il progetto per Claude Code. Leggilo per intero prima di scrivere codice
e rispetta le regole qui sotto in ogni sessione.

## 1. Il gioco in breve

**Kessler Line** è un gioco di carte tattico a turni per Android, ambientato nello spazio.
Il giocatore è un Ammiraglio che parte dai margini della galassia e avanza settore dopo
settore verso il Nucleo Galattico. Ogni settore ha un ambiente, nemici e regole proprie.

Il gioco ha due livelli:
1. **Scontro** — battaglie di carte 1 contro 1 (giocatore contro IA) su tre orbite.
2. **Progressione** — mappa della campagna, carte che salgono di livello, Ammiragli con talenti.

Il nome viene dalla sindrome di Kessler (reazione a catena di detriti in orbita):
i **rottami** delle navi distrutte sono una risorsa centrale del gioco.

## 2. Regole sul copyright (obbligatorie)

- Non usare MAI nomi, termini, loghi o asset di altri giochi o franchise
  (niente nomi di carte, fazioni, risorse o meccaniche presi da altri titoli).
- Non citare altri giochi nel codice, nei commenti, nei testi di gioco o nei file dello store.
- Tutti gli asset (grafica, effetti, suoni, musica) li crei tu con codice, seguendo il
  capitolo 13. Font e eventuali asset esterni solo con licenza OFL/CC0, documentata in
  `assets/LICENSES.md`.
- Tutti i nomi del gioco vengono dal glossario qui sotto. Se serve un nome nuovo, inventalo
  originale e aggiungilo al glossario.

## 3. Glossario dell'universo

| Termine | Significato |
|---|---|
| Ammiraglio | Il "personaggio" del giocatore: ha un Ordine (abilità attiva) e un albero di talenti |
| Ammiraglia | La nave madre di ciascun lato; se arriva a 0 Scafo, la partita è persa |
| Orbite | Le tre file del campo per ciascun lato: Vicina, Media, Lontana |
| Energia | La risorsa per giocare le carte in battaglia (cresce di 1 per turno, max 10) |
| Rottami | Token lasciati dalle navi distrutte; si recuperano per ottenere energia extra |
| Ordine dell'Ammiraglio | Abilità attiva dell'Ammiraglio, usabile una volta per turno |
| Ferrolega, Quarzo Vivo, Elio-3 | Risorse della campagna (fuori dalla battaglia) |
| Spezzalune | Carta leggendaria unica (non nell'MVP) |

**Fazioni**
- **Concordato Solare** — umani, solidi e difensivi, strutture e scudi.
- **Clan dei Rottamai** — veloci e opportunisti, vivono di Rottami.
- *(dopo l'MVP)* **Covata di Vel'Kar** (sciami), **Assemblea Silente** (macchine), **Custodi dell'Eco** (fazione finale).

**Settori della campagna** (solo il Settore 1 nell'MVP)
1. Sistema Natale — nessun modificatore (tutorial)
2. Cintura di Frantumi — un asteroide blocca un'orbita a caso ogni 3 turni
3. Giganti di Tempesta — gli scudi non si ricaricano
4. Nebulosa Cremisi — la mano dell'avversario è nascosta e anche il costo delle sue carte
5. Confine delle Sfere — l'energia arriva a sbalzi (+0/+2 alternati)
6. Pozzo Nero — le navi nell'orbita Vicina subiscono 1 danno a fine turno
7. Nucleo Galattico — i modificatori precedenti a rotazione

## 4. Stack tecnico

- **Motore:** Godot 4 (ultima versione stabile 4.x), linguaggio **GDScript** con tipizzazione statica.
- **Piattaforma:** Android, orientamento **verticale**, risoluzione base 1080×1920, input touch.
- **Test:** GUT (Godot Unit Test) per la logica di gioco.
- **Dati delle carte:** file JSON in `data/` (mai valori di bilanciamento scritti nel codice).
- **Salvataggi:** JSON in `user://save.json`, con un campo `version` per le migrazioni future.
- **Controllo versione:** git, un commit per ogni passo completato e funzionante.

## 5. Architettura (regole chiave)

1. **La logica di battaglia è separata dalla grafica.** `scripts/core/` contiene solo
   codice puro (nessun Node, nessuna scena): stato della partita, regole, azioni, IA.
   La UI legge lo stato e invia azioni; non modifica mai lo stato direttamente.
2. **Azioni come comandi.** Ogni mossa è un oggetto azione (`PlayCard`, `Attack`, `Move`,
   `Salvage`, `UseOrder`, `EndTurn`) validato e applicato dal motore. Il motore emette eventi
   (`ship_destroyed`, `damage_dealt`…) che la UI usa per le animazioni.
3. **Determinismo.** Un unico RNG con seed per partita: stessa seed + stesse azioni = stessa partita.
   Serve per i test, il replay e il debug.
4. **Dati prima del codice.** Carte, Ammiragli, missioni e settori si definiscono nei JSON.
   Gli effetti delle carte sono costruiti da un insieme piccolo di effetti riutilizzabili
   (`deal_damage`, `heal_hull`, `add_shield`, `draw`, `gain_energy`, `spawn_ship`, `move_ship`…).
5. **Il motore gira headless.** Deve essere possibile simulare una partita IA contro IA
   da riga di comando (utile per il bilanciamento).

## 6. Struttura delle cartelle

```
kessler-line/
├── CLAUDE.md
├── project.godot
├── data/
│   ├── cards.json
│   ├── admirals.json
│   ├── sectors.json
│   └── missions.json
├── scripts/
│   ├── core/          # logica pura: state, rules, actions, effects, ai
│   ├── meta/          # campagna, progressione, salvataggi
│   └── ui/            # script delle scene
├── scenes/
│   ├── battle/
│   ├── campaign/
│   └── menus/
├── assets/            # segnaposto + LICENSES.md
├── tests/             # test GUT
└── tools/             # script di simulazione e bilanciamento
```

## 7. Regole di battaglia (versione MVP)

Questi valori sono il punto di partenza e devono stare in `data/` o in un file di
configurazione, per poterli ritoccare senza cambiare il codice.

**Preparazione**
- Mazzo da 20 carte, mano iniziale 4 carte (chi gioca per secondo ne pesca 5).
- Ogni Ammiraglia ha 30 Scafo.
- Massimo 3 navi per orbita per lato.

**Turno**
1. Energia massima +1 (max 10), energia ripristinata.
2. Gli scudi di tutte le proprie navi tornano al valore massimo.
3. Si pesca 1 carta (con il mazzo vuoto, l'Ammiraglia subisce danni crescenti: 1, 2, 3…).
4. Fase azioni libera: giocare carte, attaccare, muovere, recuperare, usare l'Ordine.
5. Fine turno.

**Navi**
- Statistiche: `costo`, `attacco`, `scudo`, `scafo`, `gittata` (1–5).
- Il danno colpisce prima lo Scudo, poi lo Scafo. A Scafo 0 la nave è distrutta.
- Una nave appena schierata non può attaccare in quel turno (salvo la parola chiave Carica).
- Ogni nave può **attaccare** oppure **spostarsi** di un'orbita adiacente, una volta per turno.
- **Distanza** tra l'orbita propria `i` e l'orbita nemica `j` (Vicina=1, Media=2, Lontana=3):
  `distanza = i + j - 1`. Una nave può attaccare se `distanza <= gittata`.
- L'Ammiraglia nemica è attaccabile solo se l'orbita Vicina nemica è vuota
  (distanza = `i + 3`).
- Il bersaglio non risponde all'attacco (niente contrattacco nell'MVP).

**Rottami**
- Una nave distrutta lascia sul campo comune `ceil(costo / 2)` Rottami.
- Recupero: una volta per turno, costa 1 energia, raccoglie fino a 3 Rottami;
  ogni Rottame dà 1 energia temporanea usabile subito in quel turno.

**Tipi di carta**: Nave, Tattica (effetto immediato), Struttura (occupa un posto in un'orbita,
non attacca, ha effetti passivi), Tecnologia (bonus permanente per la partita).

**Parole chiave MVP**
- **Carica** — può attaccare il turno in cui viene schierata.
- **Scorta** — le navi nemiche devono colpire prima le navi con Scorta raggiungibili.
- **Occultamento** — non può essere bersagliata finché non attacca per la prima volta.
- **Raffica (tipo)** — dopo aver distrutto una nave del tipo indicato, può attaccare di nuovo.
- **Ultimo segnale** — effetto quando la nave viene distrutta.

**Ordine dell'Ammiraglio**: costa 2 energia, una volta per turno, effetto definito per Ammiraglio.

## 8. Progressione (versione MVP)

- **Livelli delle carte:** ogni carta ha un livello (1–10). Si sale usando copie della carta
  + Ferrolega. Ogni livello aumenta le statistiche secondo una tabella in `data/`.
  In battaglia il livello è mostrato sulla carta.
- **Ammiragli:** ottengono esperienza dalle vittorie; ogni livello dà 1 punto talento.
  MVP: un albero con 3 rami (Assalto, Difesa, Logistica), 3 talenti per ramo.
- **Campagna:** mappa del Settore 1 con 6 missioni + 1 boss, sbloccate in sequenza.
  Ogni missione può essere ripetuta in Normale, Veterano e Incubo (più ricompense,
  modificatori più duri).
- **Ricompense:** Ferrolega, Quarzo Vivo, Elio-3, copie di carte, esperienza Ammiraglio.

## 9. Ambito dell'MVP (cosa costruire adesso)

- 2 fazioni (Concordato Solare, Clan dei Rottamai), 1 Ammiraglio ciascuna.
- 30 carte in tutto (12 per fazione + 6 neutrali), definite in `data/cards.json`.
- Battaglia completa contro un'IA semplice (greedy: valuta ogni azione legale con un
  punteggio e sceglie la migliore, ripetendo finché ha energia).
- Settore 1 completo con boss (il boss ha regole uniche, ad esempio occupa tutte le orbite).
- Livelli delle carte, talenti degli Ammiragli, salvataggio.
- Build Android installabile (APK di debug).

**Fuori dall'MVP** (non implementare finché non richiesto): PvP, acquisti, account online,
pubblicità, settori 2–7, altre fazioni, modalità roguelike, spedizioni a tempo.

## 10. Piano di lavoro (milestone)

Completa una milestone alla volta. Alla fine di ognuna: test che passano, commit, e un breve
riepilogo di cosa è stato fatto e di come provarlo.

- **M0 — Setup:** progetto Godot 4, struttura cartelle, GUT installato, git, impostazioni
  Android verticale 1080×1920, scena principale vuota.
- **M1 — Motore di battaglia:** stato, azioni, regole del capitolo 7, RNG con seed, eventi.
  Test GUT per ogni regola (distanza, scudi, rottami, parole chiave, fine partita).
- **M2 — Dati delle carte:** caricamento JSON, sistema di effetti, le 30 carte MVP,
  validazione dei dati all'avvio (errore chiaro se un JSON è sbagliato).
- **M3 — IA + simulatore:** IA greedy e script `tools/simulate.gd` che gioca N partite
  IA contro IA e stampa le statistiche (percentuale di vittorie, durata media, carte più giocate).
- **M4 — UI di battaglia:** campo con tre orbite per lato, mano in basso, carte trascinabili,
  frecce per gli attacchi, indicatori di energia/scafo/rottami, animazioni semplici dagli eventi.
- **M5 — Campagna:** mappa del Settore 1, schermata pre-missione, ricompense, salvataggio.
- **M6 — Progressione:** livelli delle carte, editor del mazzo, talenti degli Ammiragli.
- **M7 — Android:** export APK di debug, test su dispositivo, controlli touch rifiniti,
  gestione del tasto indietro e della pausa dell'app.

## 11. Convenzioni

- Codice, nomi di file e identificatori in **inglese**; testi di gioco in **italiano**
  tramite file di traduzione (`.csv` di Godot) per poter aggiungere l'inglese in seguito.
- GDScript tipizzato (`var hp: int`, `func attack(target: Ship) -> void`).
- `snake_case` per file e funzioni, `PascalCase` per classi (`class_name`).
- Niente numeri magici: le costanti di bilanciamento stanno in `data/`.
- Funzioni brevi; ogni regola complessa ha un test.
- Prima di modifiche grandi, proponi un piano breve e aspetta conferma.

## 12. Come lavorare con me (lo sviluppatore)

- Sono agli inizi con Godot: quando introduci un concetto nuovo (segnali, risorse, autoload),
  spiegalo in due righe.
- Dopo ogni milestone dimmi esattamente come provarla (quale scena aprire, quale comando lanciare).
- Se una regola di gioco è ambigua, scegli l'opzione più semplice, segnalalo e annotala
  in `docs/decisions.md`.

## 13. Asset generati con codice

Non ci sono artisti: tutti gli asset sono prodotti da te tramite codice, in modo
riproducibile. Ogni asset deve poter essere rigenerato da uno script.

**Stile visivo: "neon tattico"**
- Grafica vettoriale piatta su fondo spaziale scuro, linee luminose (glow), silhouette nette.
- Ispirazione generica: schermi radar, ologrammi, plance di comando. Niente illustrazioni pittoriche.
- Palette per fazione, definita in `art/style.json` e usata da tutti gli script:
  - Concordato Solare: blu e bianco, forme squadrate e simmetriche.
  - Clan dei Rottamai: arancio e ruggine, forme asimmetriche, pezzi saldati.
  - Neutrali: grigio e verde acqua.
  - Sfondo e UI: blu notte, ciano per le evidenziazioni, rosso per danni, oro per i leggendari.
- Prima di produrre asset in serie, scrivi `art/STYLE_GUIDE.md` (palette, spessori di linea,
  griglia, regole per le silhouette) e fammi approvare 2–3 esempi.

**Come produrli**
| Asset | Tecnica |
|---|---|
| Navi e strutture | SVG generati da script Python in `art/generators/` a partire da parametri (scafo, ali, armi, motori) e dalla palette di fazione; Godot importa gli SVG direttamente |
| Illustrazioni delle carte | Composizione SVG: la nave su sfondo di settore + elementi grafici della fazione |
| Cornici, icone, UI | SVG scritti a mano o generati, un file per elemento, coerenti con lo style guide |
| Pianeti, stelle, nebulose | Shader Godot (`.gdshader`) procedurali con seed, così ogni settore ha il suo cielo |
| Esplosioni, laser, scudi, rottami | Shader e `GPUParticles2D` di Godot |
| Effetti sonori | Script Python (numpy) che sintetizzano WAV: laser, esplosioni, click, pesca carta |
| Musica | Tracce ambient procedurali generate con Python (pad, arpeggi lenti) in OGG, una per settore |
| Font | Solo font con licenza OFL (es. da Google Fonts), salvati in `assets/fonts/` con la licenza |

**Pipeline**
- Gli script stanno in `art/generators/` e scrivono in `assets/`. Un comando unico
  (`python art/build_assets.py`) rigenera tutto.
- Dopo aver generato immagini, convertine un campione in PNG e **guardalo** per controllare
  qualità e leggibilità (silhouette riconoscibile anche a 128 px, contrasto sufficiente).
- Prepara una scena `scenes/debug/asset_gallery.tscn` che mostra tutti gli asset insieme,
  per valutare la coerenza dello stile.
- I dati delle carte riferiscono gli asset per id (`"art": "ship_concord_frigate"`),
  mai per percorso diretto.

**Quando farlo nel piano**: in M0 crea la palette e lo style guide; in M4 genera gli asset
per le 30 carte MVP e la UI di battaglia; in M5 sfondi e musica del Settore 1.

## 14. Vault di documentazione

- La cartella `docs/` è il vault del progetto (wiki mantenuto da Claude): parti da `docs/index.md`.
- A inizio sessione leggi `docs/piano.md` (stato del lavoro) e le ultime voci di `docs/log.md`.
- Aggiorna il vault secondo le regole di `docs/schema.md` dopo ogni modifica rilevante
  (regole, architettura, ambiente, decisioni, fine milestone).
- Percorsi degli strumenti e comandi: `docs/tecnica/ambiente-sviluppo.md`.
