# Style guide — "neon tattico" (BOZZA)

> Stato: **bozza M0**, da approvare insieme a 2–3 esempi prima di produrre asset in serie (M4).
> I valori numerici e i colori stanno in `art/style.json`: questo documento spiega come usarli.

## 1. Idea
Grafica vettoriale piatta su fondo spaziale scuro. Linee luminose, silhouette nette, pochi
dettagli interni. Riferimenti generici: schermi radar, ologrammi, plance di comando.
Niente illustrazioni pittoriche, niente sfumature realistiche, niente texture fotografiche.

## 2. Palette
| Ruolo | Chiave in `style.json` | Uso |
|---|---|---|
| Sfondo | `ui.background`, `ui.background_deep` | Fondo di schermate e carte |
| Pannelli | `ui.panel`, `ui.panel_border` | Riquadri, mano, indicatori |
| Griglia | `ui.grid` | Linee guida delle orbite, reticoli radar |
| Testo | `ui.text`, `ui.text_dim` | Testo principale e secondario |
| Evidenziazione | `ui.highlight` (ciano) | Selezione, bersagli validi, mosse possibili |
| Danno | `ui.damage` (rosso) | Numeri di danno, Scafo basso, attacchi |
| Cura | `ui.heal` | Ripristino di Scafo |
| Energia | `ui.energy` | Indicatore e costo delle carte |
| Rottami | `ui.scrap` | Token e contatore dei Rottami |
| Leggendario | `ui.legendary` (oro) | Solo carte leggendarie |

Fazioni (`factions.*`): ogni fazione ha `primary` (linee principali), `secondary`, `accent`
(glow e dettagli) e `dark` (riempimenti).

| Fazione | Colori | Forme |
|---|---|---|
| Concordato Solare | blu `#3D8BFF` + bianco `#EAF2FF` | Squadrate, **simmetriche** sull'asse verticale, angoli a 90° o 45° |
| Clan dei Rottamai | arancio `#FF7A1A` + ruggine `#B5532A` | **Asimmetriche**, pezzi aggiunti, saldature, angoli irregolari |
| Neutrali | grigio `#9AA3AD` + verde acqua `#2EC4B6` | Modulari, angoli arrotondati |

Regole:
- Il colore di fazione si usa per le linee; i riempimenti sono il `dark` della fazione o lo sfondo.
- Rosso e oro sono **riservati** (danno e leggendario): mai usarli come colore principale di una nave.
- Testo sempre con contrasto ≥ 4,5:1 sullo sfondo (verificato da un test automatico).

## 3. Linee e griglia
- Tela base delle navi: **256×256** unità SVG, griglia di **8** unità.
- Contorno principale: **4** unità; dettagli interni: **2** unità.
- Glow: copia sfocata della linea (sfocatura **3**, opacità **0,6**) sotto la linea netta.
- Estremità e giunzioni delle linee arrotondate per il Concordato, nette (miter) per i Rottamai.

## 4. Silhouette delle navi
- La nave punta **verso l'alto** (verso il nemico).
- Deve essere riconoscibile a **128 px** come sagoma piena, senza dettagli interni.
- La classe di nave si legge dalla **dimensione e dalla forma**: le classi piccole sono strette
  e appuntite, le grandi larghe e massicce.
- Ogni nave ha almeno un **motore** visibile in basso (punto luminoso nel colore `accent`).
- Massimo 3–4 elementi interni (ponte, armi, pannelli). Il vuoto fa parte dello stile.

## 5. Carte (da definire in M4)
- Formato verticale, cornice nel colore della fazione, illustrazione al centro su sfondo di settore.
- Costo in alto a sinistra (energia), statistiche in basso (attacco, scudo, scafo, gittata),
  livello visibile sulla carta.

## 6. Controllo qualità
- Ogni gruppo di asset generati: anteprima PNG a 128 px e a dimensione piena, da guardare.
- Galleria `scenes/debug/asset_gallery.tscn` per valutare la coerenza.
