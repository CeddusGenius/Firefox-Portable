# Firefox-Portable
Lanceur C# natif et guide pour rendre Mozilla Firefox 100 % portable sous Windows.

## Fonctionnalités

- **Démarrage silencieux :** Binaire généré en mode graphique via `csc.exe`, sans ouvrir de terminal au lancement.
- **Cloisonnement des données :** Redirige les variables d'environnement et le profil utilisateur (`-profile`) vers un répertoire local `Data\`, garantissant l'absence de traces sur la machine hôte.
- **Glisser-déposer :** Ouvre directement les liens ou documents locaux déposés sur `Firefox_Portable.exe`.

## Préparation

### 1. Obtenir les binaires de Firefox (sans installation)

1. Téléchargez l'installeur complet de [Mozilla Firefox (`.exe`)](https://www.firefox.com/fr/download/all/) pour Windows depuis le site officiel.
2. Ouvrez l'archive avec **7-Zip** et extrayez le contenu du dossier `core\` dans un sous-répertoire nommé `App\`.

### 2. Organisation des fichiers

Créez un dossier principal (par exemple `Firefox_Portable\`) et placez-y les éléments suivants :

- `App\` : Contient les binaires extraits du navigateur (dont `firefox.exe`).
- `launcher.cs` : Fichier source du lanceur.
- `build.bat` : Script d'automatisation qui compile le programme et récupère l'icône de `firefox.exe`.

### 3. Générer l'exécutable

Double-cliquez sur **build.bat** pour produire **Firefox_Portable.exe** doté de son icône native.

Une fois la compilation réussie, vous pouvez effacer `launcher.cs` et `build.bat`.
