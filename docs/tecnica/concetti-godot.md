---
tipo: tecnica
aggiornato: 2026-12-20
---

# Concetti di Godot (spiegati in breve)

Promemoria per chi è agli inizi con Godot. Si aggiunge una voce ogni volta che il progetto
introduce un concetto nuovo.

| Concetto | In due righe |
|---|---|
| **Nodo** (`Node`) | Il mattone di base: ogni cosa sullo schermo o con un comportamento è un nodo. I nodi si organizzano ad albero. |
| **Scena** (`.tscn`) | Un albero di nodi salvato in un file e riutilizzabile, come un "prefabbricato". Il gioco è fatto di scene annidate. |
| **Script** (`.gd`) | File GDScript attaccato a un nodo per dargli un comportamento. Può anche essere una classe pura senza nodo (come in `scripts/core/`). |
| **`class_name`** | Dà un nome globale a una classe, così si può usare ovunque senza caricarla con il percorso. |
| **`RefCounted`** | Classe base per oggetti di sola logica, liberati automaticamente quando non servono più. La useremo per lo stato e le regole. |
| **Segnale** (`signal`) | Messaggio che un oggetto emette ("è successo qualcosa") e che altri ascoltano senza conoscersi. Utile per collegare motore e UI. |
| **Risorsa** (`Resource`) | Oggetto di dati salvabile su file (`.tres`). Noi useremo soprattutto JSON per i dati di gioco. |
| **Autoload** | Script o scena caricato all'avvio e sempre disponibile con un nome globale. Utile per servizi come il caricamento dei dati o il salvataggio. |
| **`res://`** | Percorso dentro il progetto (sola lettura nel gioco esportato). |
| **`user://`** | Cartella scrivibile dell'utente sul dispositivo: lì va `save.json`. |
| **Headless** | Godot avviato senza finestra (`--headless`): serve per test e simulazioni da riga di comando. |
| **Export template** | Versione precompilata del motore usata per creare l'APK Android. Si installa una volta per versione di Godot. |
| **`project.godot`** | File di testo con tutte le impostazioni del progetto (risoluzione, scena iniziale, plugin). Si modifica da *Progetto → Impostazioni progetto*. |
| **`.gdignore`** | File vuoto: Godot ignora la cartella che lo contiene (usato per `docs/` e per gli script Python). |
| **File `.uid`** | Godot assegna a ogni script un identificativo stabile salvato in `nome.gd.uid`, così i riferimenti non si rompono se il file si sposta. Vanno messi in git. |
| **Cartella `.godot/`** | Cache dell'editor (file importati). Si rigenera da sola, non va in git. |
| **Stretch mode** | Come il gioco si adatta a schermi di dimensioni diverse da 1080×1920: `canvas_items` scala l'interfaccia, `expand` allarga l'area visibile invece di mettere bande nere. |
| **Plugin dell'editor** | Estensione dell'editor in `addons/`, attivata in *Impostazioni progetto → Plugin*. GUT è un plugin: aggiunge il pannello dei test. |
| **`--write-movie`** | Opzione di avvio che salva ogni fotogramma come immagine: la usiamo per controllare l'aspetto del gioco senza aprire l'editor. |
| **Self-contained mode** | Se accanto all'eseguibile di Godot c'è un file `._sc_`, le impostazioni dell'editor restano in quella cartella invece che in `%APPDATA%`. |

Vedi anche: [[architettura]], [[stack]].
