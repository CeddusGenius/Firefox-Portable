# Firefox-Portable
Lanceur C# natif et guide pour rendre Mozilla Firefox 100 % portable sous Windows.

## Fonctionnalités

- **Démarrage silencieux :** Binaire généré en mode graphique via `csc.exe`, sans ouvrir de terminal au lancement.
- **Isolation totale :** Force le stockage du profil utilisateur (`-profile`) et redirige les dossiers temporaires et applicatifs vers un répertoire local `Data\`.
- **Ouverture rapide :** Prend en charge le glisser-déposer de fichiers HTML, PDF ou d'URL directement sur `Firefox_Portable.exe`.

## Préparation

### 1. Extraire les fichiers du navigateur

1. Téléchargez le programme d'installation complet de [Mozilla Firefox (`.exe`)](https://www.firefox.com/fr/download/all/) pour Windows depuis le site officiel.
2. Ouvrez l'archive avec **7-Zip** et extrayez le contenu du dossier `core\` dans un sous-répertoire nommé `App\`.

### 2. Organisation des fichiers

Créez un dossier principal (par exemple `Firefox_Portable\`) et placez-y les éléments suivants :

- `App\` : Contient les binaires extraits du navigateur (dont `firefox.exe`).
- `launcher.cs` : Fichier source du lanceur.
- `extract.cs` : L'outil d'extraction de l'icône haute résolution.
- `build.bat` : Script d'automatisation qui compile le programme et récupère l'icône de `firefox.exe`.

### 3. Générer l'exécutable

Lancez **build.bat** par un double-clic pour générer **Firefox_Portable.exe** avec l'icône officielle de Firefox.

Après la génération, supprimez les trois fichiers de construction (`launcher.cs`, `extract.cs` et `build.bat`) pour ne garder que `Firefox_Portable.exe` et `App\`.
