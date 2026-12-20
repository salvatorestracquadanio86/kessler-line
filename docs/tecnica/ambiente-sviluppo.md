---
tipo: tecnica
aggiornato: 2026-12-20
---

# Ambiente di sviluppo

Macchina: Windows 11 Pro. Strumenti portabili in `C:\SourceCode\_tools\` (decisione D-003 in [[decisions]]).
Per disinstallare basta cancellare la cartella.

## Software installato
| Software | Versione | Percorso | Note |
|---|---|---|---|
| Godot (editor) | 4.7.2-stable | `C:\SourceCode\_tools\godot\Godot_v4.7.2-stable_win64.exe` | Self-contained (file `._sc_`): impostazioni in `godot\editor_data\` |
| Godot (console) | 4.7.2-stable | `C:\SourceCode\_tools\godot\Godot_v4.7.2-stable_win64_console.exe` | Da usare in terminale: mostra l'output (test, simulazioni) |
| Export template | 4.7.2.stable, **solo Android** | `godot\editor_data\export_templates\4.7.2.stable\` | Template desktop/web rimossi per risparmiare ~1 GB |
| JDK | Temurin 17.0.21.1 | `C:\SourceCode\_tools\jdk17` | Il JDK 19 di sistema (`C:\Java`) non è usato da Godot |
| Android SDK | cmdline-tools latest, platform-tools 37.0.3, build-tools 35.0.1, platform android-35 | `C:\SourceCode\_tools\android-sdk` | NDK e CMake non installati (D-004) |
| Keystore di debug | — | `godot\editor_data\keystores\debug.keystore` | Generata da Godot, password `android` |
| GUT | 9.7.1 (MIT) | `addons/gut/` nel repository | Compatibile con Godot 4.7.x |
| Python | 3.14.7 | `%LOCALAPPDATA%\Python\pythoncore-3.14-64` | Già presente |
| numpy | 2.5.2 | pacchetto utente pip | Sintesi audio |
| soundfile | 0.14.0 | pacchetto utente pip | Scrittura WAV e **OGG** (verificato) |
| Git | già presente | `C:\Program Files\Git` | |

## Impostazioni dell'editor già configurate
In `godot\editor_data\editor_settings-4.7.tres`:
- `export/android/java_sdk_path = C:/SourceCode/_tools/jdk17`
- `export/android/android_sdk_path = C:/SourceCode/_tools/android-sdk`

## Verifiche fatte (2026-12-20)
- `godot --version` → `4.7.2.stable.official.ed1daf0bf`
- Progetto di prova: GUT da riga di comando, 2 test verdi.
- Godot headless converte un SVG in PNG 128×128 correttamente (D-005).
- `soundfile` supporta il formato OGG.

## Comandi
```powershell
# Variabile comoda per il terminale
$godot = "C:\SourceCode\_tools\godot\Godot_v4.7.2-stable_win64_console.exe"

# Aprire l'editor sul progetto
& "C:\SourceCode\_tools\godot\Godot_v4.7.2-stable_win64.exe" --editor --path C:\SourceCode\kessler-line

# Test (le opzioni stanno in .gutconfig.json)
& $godot --headless --path C:\SourceCode\kessler-line -s addons/gut/gut_cmdln.gd

# Avviare il gioco e salvare 3 fotogrammi PNG (verifica visiva senza editor)
& $godot --path C:\SourceCode\kessler-line --write-movie C:\SourceCode\_tools\preview\frame.png --quit-after 3
```

## Push su GitHub
In questo terminale non c'è un login a GitHub (nessun gestore di credenziali, `gh` non installato).
Il primo push va fatto dallo sviluppatore in un proprio terminale:
```powershell
cd C:\SourceCode\kessler-line
git config --global credential.helper manager   # Git Credential Manager, incluso in Git per Windows
git push -u origin main                          # si apre il browser per il login
```
Dopo il primo login le credenziali restano salvate e i push successivi funzionano anche da Claude.

## Spazio disco
Budget disponibile all'inizio: ~50 GB (57,9 GB liberi su C:).

| Voce | Occupazione |
|---|---|
| Godot editor + template Android | 602 MB |
| JDK 17 | 303 MB |
| Android SDK | 416 MB |
| **Totale `_tools`** | **1,3 GB** |
| numpy + soundfile | ~35 MB |
| GUT nel repository | 2,4 MB |
| Spazio libero su C: dopo l'installazione | 55,3 GB |

Previsioni future: cache `.godot/` del progetto (centinaia di MB al massimo), asset generati
(decine di MB), APK di debug (~100–150 MB ciascuno, da non accumulare).
Se servisse la build Gradle: NDK + CMake ≈ 2,5 GB.

## Aggiornamenti futuri
- Quando GUT supporterà Godot 4.8: scaricare editor e template 4.8 (stesse operazioni),
  aggiornare GUT, aggiornare questa pagina e D-001.
