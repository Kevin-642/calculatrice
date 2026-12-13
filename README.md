# Calculatrice Cosmique

Calculatrice Android Flutter simple et scientifique, pensée pour une publication propre sur Google Play.

## Fonctionnalites

- Opérations de base avec priorité mathématique.
- Parenthèses, puissances, notation scientifique et multiplication implicite.
- Point ou virgule pour saisir les nombres décimaux.
- Fonctions scientifiques : trigonométrie, logarithmes, racine, factorielle,
  pourcentage, inverse, valeur absolue, exponentielle, π et e.
- Modes degrés et radians.
- Mémoire MC, MR, M+ et M−, conservée après la fermeture.
- Historique local interactif des 12 derniers calculs, conservé après la fermeture.
- Appui long sur la touche de suppression pour effacer l’expression.
- Mode contraste élevé conservé entre les sessions.
- Messages explicites pour les opérations impossibles.
- Ouverture cosmique animée, splash Android sombre, nébuleuses, orbites et étoiles.
- Fonctionne hors ligne et ne demande aucune permission Android.

## Architecture

- `lib/calculator_engine.dart` : analyse et évaluation sécurisée des expressions.
- `lib/calculator_controller.dart` : état, règles de saisie et opérations scientifiques.
- `lib/calculator_preferences.dart` : persistance locale des réglages et de l’historique.
- `lib/main.dart` : interface Flutter et composants visuels.

Les fichiers `index.html`, `style.css` et `app.js` appartiennent à l’ancien prototype
web. Ils sont conservés uniquement comme référence et ne font pas partie de
l’application Android publiée.

## Developpement

### Accueil de Noël

L’accueil de Noël apparaît du 1er au 31 décembre inclus, chaque année, selon
la date locale du téléphone. Le calendrier est réévalué à minuit et au retour
d’arrière-plan ; l’accueil habituel revient le 1er janvier. Les boutons Fermer,
Continuer et le retour Android ferment le message pour la session en cours.
Un nouveau lancement en décembre permet de le revoir.

Preview hors saison :

```powershell
flutter run --dart-define=CHRISTMAS_PREVIEW=true
```

Ne pas ajouter ce paramètre à une compilation destinée à la publication.
Le comportement normal ne nécessite aucun paramètre.

Audit ciblé Noël (7 décembre 2026) :

- Application Flutter en français ; aucun catalogue de traduction supplémentaire.
- Réutilisation du thème sombre/or et de l’accueil calculatrice existants ; le
  composant saisonnier reprend le principe de surveillance du calendrier Movember.
- Illustration validée convertie sans recadrage en `assets/brand/christmas_cosmic.webp` :
  1254 × 1254, qualité 85, 375 494 octets contre 2 805 764 octets en PNG (−86,6 %).
- Image chargée uniquement pendant l’affichage du message ; pas de réseau,
  d’animation supplémentaire ni d’attente imposée. L’état du calculateur reste
  monté et ses animations sont suspendues derrière le message. Le temps de
  démarrage n’a pas fait l’objet d’une mesure sur appareil physique.
- Suppression préalable de `movember_2026.png` conservée : déclaration d’asset
  retirée et logo habituel utilisé dans l’en-tête. Ancienne carte Movember conservée.
- Moteur, contrôleur, persistance, permissions, SDK et services non modifiés.
  Android : minSdk 24, targetSdk/compileSdk 36 ; aucun service ni permission
  sensible dans le manifeste principal. Aucune migration réglementaire nécessaire
  pour cette modification d’interface ; aucune échéance réglementaire invoquée.
- Déclarations Play Console / Data Safety non consultées et aucune publication
  effectuée. Cette vérification ciblée ne constitue pas un audit complet Play.
- Analyse Flutter sans problème et 36 tests réussis, dont limites calendaires,
  changement d’année, reprise, preview, fermeture et formats portrait/paysage/tablette.
- Compilation `flutter build apk --debug --no-pub` réussie :
  `build/app/outputs/flutter-apk/app-debug.apk` (application de test `.dev`).
  Livraison de Noël : version `1.2.3+8` (code 7 déjà utilisé sur Google Play). AAB de production généré avec
  `flutter build appbundle --release --no-pub`, sans `CHRISTMAS_PREVIEW`, dans
  `build/app/outputs/bundle/release/app-release.aab`.
  La création de cet artefact ne constitue pas une publication sur Google Play.
  Vérification du 13 décembre 2026 : signature validée par `jarsigner -verify`
  et code 8 confirmé dans le manifeste de production. Taille : 41 552 867 octets.
  SHA-256 : `ff25daa4c279a3ec1bfdd01eb3a6c5102af0a55ac3b6d30df96ff351ab273419`.

```powershell
flutter pub get
flutter analyze
flutter test
flutter run
```

## Build Play Store

Avant l’envoi sur Google Play, crée une clé de signature Android et ajoute un fichier
`key.properties` à la racine du projet. Ce fichier est ignoré par Git.

Exemple de `key.properties`:

```properties
storePassword=mot_de_passe_du_store
keyPassword=mot_de_passe_de_la_cle
keyAlias=upload
storeFile=C:/chemin/vers/upload-keystore.jks
```

Puis génère l’Android App Bundle :

```powershell
flutter build appbundle --release
```

Le fichier à envoyer dans Play Console sera dans :

```text
build/app/outputs/bundle/release/app-release.aab
```

## Publication

Consulte [PLAY_STORE_CHECKLIST.md](PLAY_STORE_CHECKLIST.md) avant de publier.
