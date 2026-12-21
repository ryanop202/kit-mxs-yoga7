# Kit MXS : instructions pour Claude

> Si tu lis ceci depuis GitHub : clone le dépôt (`git clone https://github.com/ryanop202/kit-mxs-yoga7`), ou télécharge le ZIP (Code > Download ZIP) et dézippe-le, puis travaille dans ce dossier.

Tu aides un joueur de **MX Simulator** à installer la snapshot, le mod graphique **MXS Remastered** et des réglages pensés pour son PC. Un ami lui a préparé ce kit. Objectif : que le jeu soit **fluide ET beau**.

PC visé : **Lenovo Yoga 7, AMD Ryzen 5 7535U avec Radeon 660M intégrée** (la puce graphique partage la RAM, il n'y a pas de carte graphique dédiée).

## Contenu du dossier

| Fichier | Rôle |
|---|---|
| `installer.ps1` | Fait tout. Lis-le avant de le lancer. |
| `fichiers/mx-2026-05-14-1684.exe` | Snapshot MX Simulator 2026-05-14-1684 (exécutable du jeu, sans licence) |
| `fichiers/opengl32.dll` | MXS Remastered : se place dans le dossier du jeu, à côté de `MX Simulator.exe` |
| `LANCER.bat` / `RESTAURER.bat` | La même chose en double-clic, pour le joueur |

Ce que fait `installer.ps1` :
1. Trouve le dossier du jeu (registre de désinstallation, sinon `C:\Program Files (x86)\MX Simulator`).
2. Sauvegarde `MX Simulator.exe`, `mx.exe` et `opengl32.dll` en `… (avant kit).exe/.dll`, puis copie la snapshot sous `MX Simulator.exe`, `mx.exe` et `mx-2026-05-14-1684.exe`, et la dll. Si le dossier est protégé, Windows demande l'autorisation administrateur : **dis au joueur de cliquer sur « Oui »**.
3. Sauvegarde puis modifie **seulement les réglages graphiques et caméra** de `%LOCALAPPDATA%\MX Simulator\config` et de `%LOCALAPPDATA%\MXS Remastered\MXS_REMASTERED.ini`. Il ne touche jamais au nom, au numéro, à la moto, aux skins, au setup, aux touches ni à la licence.
4. Avec `-Restore`, remet tout comme avant.

## Étapes

1. **Prérequis.** MX Simulator doit être installé, avec sa licence. Ce kit ne fournit pas de licence. Si le jeu n'a jamais été lancé, fais-le lancer une fois jusqu'au menu, puis fermer.
2. **Prépare le portable** avant de lancer quoi que ce soit. C'est souvent la plus grosse différence sur un portable AMD. Demande au joueur, ou guide-le :
   - **Chargeur branché.** Sur batterie, la Radeon tourne au ralenti. L'installeur prévient s'il est sur batterie.
   - Paramètres Windows > Système > Alimentation > **Mode d'alimentation : Performances optimales**.
   - **Lenovo Vantage** (s'il est installé) : mode thermique / Smart Power sur **Performances** (ou Extreme Performance).
   - **AMD Software (Adrenalin)** : pilote à jour. Graphiques > désactiver **Radeon Chill** et **Vari-Bright** (Affichage).
   - Fermer Discord, le navigateur et les launchers pendant qu'il joue.
3. **Le jeu doit être fermé.** Il réécrit sa config en quittant, ce qui écraserait les réglages. S'il est ouvert, demande au joueur de le quitter normalement (ne tue pas le processus).
4. **Installe et lance directement la snapshot** pour tester tout de suite :
   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File ".\installer.ps1" -Auto -Lancer
   ```
   Le script installe tout, puis **lance la snapshot avec MXS Remastered et les nouveaux réglages**. Préviens le joueur avant : Windows va demander l'autorisation administrateur (« Oui »), puis le jeu s'ouvre.
   Codes de sortie : `0` ok, jeu lancé · `1` erreur · `2` jeu ouvert (étape 3) · `3` jeu introuvable (relance avec `-GameDir "<dossier>"`) · `4` jeu jamais lancé (voir étape 1, puis relance cette commande).
   **Si le jeu est introuvable (code 3)** : l'installeur cherche déjà dans le registre, les raccourcis (menu Démarrer, Bureau), les dossiers classiques de tous les disques, puis sur 3 niveaux de dossiers. Le jeu est donc dans un endroit inhabituel, ou pas installé.
   - Si le jeu est ouvert, son dossier se lit avec `Get-Process 'MX Simulator','mx' | Select-Object Path`. Sinon, demande au joueur de faire clic droit sur son raccourci du jeu > *Ouvrir l'emplacement du fichier*, et de te donner le chemin.
   - Le bon dossier contient `MX Simulator.exe` (ou `mx.exe`) **et** les fichiers du jeu (`CREDITS.TXT`, `uninstall.exe`, des `.saf`). Un `.exe` copié tout seul sur le Bureau n'est pas le dossier du jeu.
   - Puis relance : `powershell -NoProfile -ExecutionPolicy Bypass -File ".\installer.ps1" -Auto -Lancer -GameDir "<dossier>"` (le chemin de l'exe marche aussi).
   - Si MX Simulator n'est pas installé du tout, il doit d'abord l'installer depuis mxsimulator.com, avec sa licence.

   La première ligne affiche le PC détecté. Si ce n'est pas une Radeon 660M ou équivalent, les réglages restent bons pour un petit PC, mais adapte la partie « Ajuster selon les FPS ».
5. **Teste avec lui.** Dis au joueur de rejoindre une piste avec d'autres pilotes. Les FPS s'affichent en haut à gauche. Demande-lui ses FPS **en course**, pas dans le menu, et s'il trouve le jeu beau et fluide. Puis ajuste avec la partie suivante, et relance le jeu pour retester après chaque changement.

## Ajuster selon les FPS

Modifie **uniquement quand le jeu est fermé**. Fichiers : `%LOCALAPPDATA%\MX Simulator\config` (format `cle=valeur`) et `%LOCALAPPDATA%\MXS Remastered\MXS_REMASTERED.ini`, section `[Graphics]`. Le joueur peut aussi régler MXS Remastered en jeu avec la **touche E**.

Pour chaque essai : demande au joueur de **quitter le jeu normalement**, modifie les fichiers, puis **relance la snapshot toi-même** pour retester :
```powershell
$jeu = "${env:ProgramFiles(x86)}\MX Simulator"   # ou le dossier affiché par l'installeur ("Jeu : ...")
Start-Process -FilePath "$jeu\MX Simulator.exe" -WorkingDirectory $jeu
```

**Règle du kit : garde `ground_texture_dim_new=2048x2048`.** Les textures du sol sont la priorité de ce preset, c'est ce qui le rend beau. On ne les baisse qu'en tout dernier recours.

**FPS trop bas (moins de 50 en course)**, baisse dans cet ordre en retestant à chaque fois :
1. La **résolution** dans le menu du jeu (Graphics) : 1600×1000 ou 1600×900, puis 1280×800. C'est le plus gros gain sur une puce intégrée.
2. `config` : `ground_detail` de 60 à 45, puis `model_detail` de 50 à 35.
3. `MXS_REMASTERED.ini` : `Bloom=0`, `AntiAliasing=0`, `DirtDetail=0.2`, `TireMarks=0.3`.
4. `config` : `model_texture_detail` de 8 à 7.
5. Dernier recours : `ground_texture_dim_new=1024x1024`.

**FPS confortables (plus de 80 en course, stables)**, remets de la beauté dans cet ordre :
1. `MXS_REMASTERED.ini` : `ShadowMap=1` (les vraies ombres, c'est ce qui change le plus le rendu). Garde `ShadowDistanceM=15`.
2. `AmbientOcclusion=0.3`, `SunRays=0.2`.
3. `config` : `ground_detail` de 60 à 75, `model_detail` de 50 à 65.

## Tout annuler

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File ".\installer.ps1" -Auto -Restore
```
