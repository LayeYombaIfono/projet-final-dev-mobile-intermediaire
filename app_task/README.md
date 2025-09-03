# Notes App - Application de Gestion de Notes

Une application Flutter moderne de gestion de notes personnelles avec système d'authentification complet.

##  Fonctionnalités

- **Authentification sécurisée** : Inscription et connexion avec nom d'utilisateur/téléphone
- **Gestion des notes** : Création, modification, suppression et visualisation des notes
- **Interface moderne** : Design épuré avec thème rose/saumon et accents verts
- **Base de données locale** : Stockage SQLite pour les utilisateurs et notes
- **Police personnalisée** : Ubuntu Regular et Bold pour une meilleure lisibilité

##  Prérequis

Avant d'installer l'application, assurez-vous d'avoir :

### 1. Flutter SDK
- **Version requise** : Flutter 3.9.0 ou supérieur
- **Installation** : [Guide officiel Flutter](https://docs.flutter.dev/get-started/install)

### 2. Environnement de développement
- **Android Studio** ou **VS Code** avec extensions Flutter/Dart
- **Émulateur Android** ou **simulateur iOS** (ou appareil physique)

### 3. Vérification de l'installation
```bash
flutter doctor
```
Assurez-vous que toutes les dépendances sont correctement installées.

##  Installation

### 1. Cloner le projet
```bash
git clone <git@github.com:LayeYombaIfono/projet-final-dev-mobile-intermediaire.git>
cd app_task
```

### 2. Installer les dépendances
```bash
flutter pub get
```

### 3. Vérifier les dépendances installées
Les packages suivants seront automatiquement installés :
- `sqflite` : Base de données SQLite
- `path` : Gestion des chemins de fichiers
- `crypto` : Chiffrement des mots de passe
- `cupertino_icons` : Icônes iOS

##  Lancement de l'application

### 1. Démarrer un émulateur
```bash
# Pour Android
flutter emulators --launch <emulator_id>

# Pour iOS (macOS uniquement)
open -a Simulator
```

### 2. Lancer l'application
```bash
flutter run
```

### 3. Compilation pour production
```bash
# Android APK
flutter build apk

# Android App Bundle
flutter build appbundle

# iOS (macOS uniquement)
flutter build ios
```

##  Guide d'utilisation

### 1. Premier lancement
- L'application s'ouvre sur la page de **connexion**
- Si vous n'avez pas de compte, cliquez sur **"S'inscrire"**

### 2. Inscription
- Saisissez votre **nom d'utilisateur ou téléphone**
- Créez un **mot de passe sécurisé**
- **Confirmez** votre mot de passe
- Cliquez sur **"S'inscrire"**

### 3. Connexion
- Entrez vos **identifiants** (nom d'utilisateur/téléphone + mot de passe)
- Cliquez sur **"Se connecter"**

### 4. Gestion des notes
Une fois connecté, vous pouvez :
- **Voir toutes vos notes** sur la page d'accueil
- **Ajouter une nouvelle note** avec le bouton "+"
- **Modifier une note** en cliquant dessus
- **Supprimer une note** avec l'icône de suppression

### 5. Structure d'une note
Chaque note contient :
- **Titre** : Nom de votre note
- **Description** : Contenu détaillé
- **Date de création/modification** : Automatiquement gérée

##  Structure du projet

```
lib/
├── database/
│   └── database_helper.dart    # Gestion SQLite
├── models/
│   ├── user.dart              # Modèle utilisateur
│   └── note.dart              # Modèle note
├── pages/
│   ├── auth/
│   │   ├── login.dart         # Page de connexion
│   │   └── register.dart      # Page d'inscription
│   ├── notes/
│   │   ├── notes_list.dart    # Liste des notes
│   │   └── note_form.dart     # Formulaire note
│   └── home.dart              # Page d'accueil
├── theme/
│   └── app_theme.dart         # Thème de l'application
└── main.dart                  # Point d'entrée
```

##  Personnalisation

### Couleurs du thème
Le thème utilise une palette **rose/saumon** avec des accents **verts/teal** :
- Couleur primaire : Rose/Saumon
- Couleur secondaire : Vert/Teal foncé
- Police : Ubuntu (Regular et Bold)

### Modification du thème
Pour personnaliser les couleurs, modifiez le fichier `lib/theme/app_theme.dart`.

## 🔧 Dépannage

### Problèmes courants

1. **Erreur "pub get failed"**
   ```bash
   flutter clean
   flutter pub get
   ```

2. **Problème de base de données**
   - Supprimez l'application de l'émulateur
   - Relancez avec `flutter run`

3. **Erreur de compilation**
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

4. **Police Ubuntu non trouvée**
   - Vérifiez que les fichiers sont dans `assets/fonts/`
   - Relancez `flutter pub get`

### Logs de débogage
```bash
flutter logs
```

##  Plateformes supportées

-  **Android** (API 21+)
-  **iOS** (iOS 12+)
-  **Web** (version de développement)
-  **Windows** (version de développement)
-  **macOS** (version de développement)
-  **Linux** (version de développement)

##  Sécurité

- Les mots de passe sont **chiffrés** avant stockage
- Base de données **locale** (pas de transmission réseau)
- Validation des données d'entrée

##  Support

Pour toute question ou problème :
1. Vérifiez la section **Dépannage**
2. Consultez la [documentation Flutter](https://docs.flutter.dev/)
3. Contactez Laye Yomba Ifono developpeur mobile 

##  Licence

Ce projet est développé dans le cadre d'un projet final de développement mobile intermédiaire.

---

**Version** : 1.0.0  
**Dernière mise à jour** : 03-09-2025 à 10h00mn
