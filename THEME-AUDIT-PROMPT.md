# RedStar Windows Theme Audit Prompt

Ce document est le point d'entrée de travail pour auditer, améliorer et publier les thèmes Windows RedStar.

## Demande de référence

### Style

Le projet décline l'identité du thème VS Code RedStar dans une direction constructiviste, brutaliste et éditoriale :

- **RedStar-Forge Dark** : noir charbon, rouge révolution, or sourd et ivoire ;
- **RedStar-Forge Light** : papier ivoire, vermillon, brun-encre et or ;
- **RedStar Dark** : noir éditorial, rouge signalétique et blanc ;
- **RedStar Light** : gris papier, rouge signalétique et noir.

Les compositions doivent conserver une esthétique géométrique, industrielle et graphique, avec diagonales, aplats rouges et architecture brutaliste.

La passe artistique peut également explorer une atmosphère :

- soviétique ou socialiste, sans propagande ni symboles politiques ajoutés artificiellement ;
- monumentale, institutionnelle, industrielle ou infrastructurelle ;
- sci-fi rétrofuturiste, cyberpunk sobre ou techno-industrielle ;
- sombre, cinématique, brumeuse et contrastée ;
- inspirée de l'architecture brutaliste, des stations, centrales, palais de la culture, tours, statues et grands espaces urbains.

L'image doit rester élégante et crédible : éviter les clichés cyberpunk, les néons multicolores, les logos, les personnages dominants, les textes intégrés et les visuels reconnaissables issus de films, jeux ou licences commerciales.

### Objectif

Créer des thèmes Windows cohérents avec RedStar pour VS Code, agréables à utiliser quotidiennement, lisibles en mode clair comme en mode sombre, et distribuables sous forme de fichiers `.theme` et `.themepack`.

### Images

Les wallpapers doivent utiliser des photographies d'architecture brutaliste ou constructiviste, légalement réutilisables, puis être recadrés et colorisés localement afin de respecter la palette et l'identité RedStar.

Vérifier systématiquement :

- la source et la licence ;
- la résolution et le ratio ;
- le cadrage sur plusieurs formats d'écran ;
- le contraste des icônes et du bureau ;
- la cohérence entre les quatre variantes ;
- la compression et le poids des fichiers.

Avant de télécharger une nouvelle image, produire une sélection de candidats avec :

- URL de la page source et URL du fichier ;
- auteur, licence et conditions de redistribution ;
- résolution native et ratio ;
- variante RedStar recommandée ;
- description du cadrage, de la zone d'icônes et du potentiel de recadrage ;
- score artistique sur 10 et justification du choix.

Ne retenir une image que si elle obtient au moins 7/10 sur la direction artistique et 7/10 sur l'adéquation au bureau Windows.

## Contexte du dépôt

Le dépôt contient :

- les fichiers Windows `.theme` à la racine ;
- les wallpapers dans `wallpapers\` ;
- les photographies sources dans `source-images\` ;
- les visuels de marque dans `brand\` ;
- les packages dans `packages\` ;
- les installateurs `.cmd` et les scripts PowerShell ;
- une licence MIT héritée de l'identité RedStar.

Les installateurs `.cmd` sont la méthode d'installation locale recommandée. Le script `package.ps1` génère les quatre fichiers `.themepack`.

## Procédure obligatoire

1. Lire ce document et `README.md` avant toute modification.
2. Vérifier l'état Git, la branche courante, le remote et les changements existants.
3. Auditer les quatre fichiers `.theme`, les images, les packages et les scripts.
4. Comparer chaque thème à la direction artistique et aux objectifs ci-dessus.
5. Produire un rapport avec un score sur 100, les points conformes, les problèmes classés par gravité et les recommandations associées aux fichiers.
6. Pour toute passe artistique, utiliser le rôle `image-art-director` décrit dans `IMAGE-DIRECTION-PROMPT.md`.
7. Rechercher des images uniquement si nécessaire, en vérifiant leur provenance et leur réutilisabilité.
8. Implémenter les améliorations justifiées sans modifier le périmètre.
9. Regénérer les packages et exécuter les validations disponibles.
10. Réaliser une seconde analyse complète après modification.
11. Corriger les problèmes introduits ou restants.
12. Vérifier le diff complet avant commit.
13. Créer un commit descriptif uniquement si toutes les validations réussissent.
14. Pousser uniquement vers le remote et la branche prévus.
15. Réanalyser l'état final après le push et signaler les améliorations restantes.

## Règles de sécurité et de publication

- Ne jamais utiliser `git reset --hard` ou `git checkout --`.
- Ne jamais écraser des changements utilisateur existants.
- Ne jamais ajouter de secret, fichier temporaire ou image sans source vérifiable.
- Ne jamais supprimer une ressource sans justification.
- Si GitHub, le remote ou le push sont indisponibles, bloquer cette étape et le signaler explicitement.
- Ne jamais présenter un commit ou un push comme réussi sans vérifier son résultat.

## Format du rapport

### Résultat

Résumé de l'état du projet et de la conformité à la demande.

### Scores

- Style et identité RedStar :
- Qualité des images :
- Cohérence entre variantes :
- Lisibilité et contraste :
- Intégrité technique :
- Packaging et installation :
- Documentation et licences :
- Score global :

### Modifications

Liste des fichiers modifiés et justification de chaque changement.

### Images

Sources, licences, dimensions, ratios, poids et raisons du choix.

### Validation

Commandes exécutées et résultats.

### GitHub

Branche, commit, remote et résultat du push.

### Améliorations restantes

Liste priorisée des améliorations qui restent pertinentes.

### Prochaine tâche recommandée

Une seule prochaine tâche concrète.
