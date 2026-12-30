# RedStar Windows Themes

Déclinaison Windows du projet [RedStar Themes pour VS Code](https://github.com/01Nightmare/RedStar). Le pack reprend ses quatre familles :

- **RedStar-Forge Dark** : noir charbon, rouge révolution, or sourd et ivoire.
- **RedStar-Forge Light** : papier ivoire, vermillon, brun-encre et or.
- **RedStar Dark** : noir éditorial, rouge signalétique et blanc.
- **RedStar Light** : gris papier, rouge signalétique et noir.

Chaque variante contient trois wallpapers JPEG composés à partir des références constructivistes du projet VS Code, avec diagonales, aplats rouges et architecture géométrique.

## Installation

La méthode recommandée est d'utiliser l'un des installateurs `.cmd` :

1. Double-cliquer sur `Install-RedStar-Forge-Dark.cmd`, `Install-RedStar-Forge-Light.cmd`, `Install-RedStar-Dark.cmd` ou `Install-RedStar-Light.cmd`.
2. Le script copie le thème et son image dans `%LOCALAPPDATA%\Microsoft\Windows\Themes\RedStar`.
3. Windows ouvre automatiquement le thème installé.

Cette méthode évite les problèmes de chemins relatifs des fichiers `.themepack`. Une publication n'est pas nécessaire pour installer un thème Windows localement.

Les fichiers `.theme` utilisent uniquement les mécanismes natifs de Windows : fond d'écran, couleurs classiques et style Aero. Les couleurs des applications modernes peuvent varier selon le mode clair/sombre de Windows.

## Créer les packages installables

Depuis PowerShell dans ce dossier :

```powershell
.\package.ps1
```

Le dossier `packages` contiendra alors quatre fichiers `.themepack` pour la distribution. Pour une installation locale fiable, utilise plutôt les fichiers `.cmd` décrits ci-dessus. Si PowerShell bloque les scripts, lancer uniquement pour la session courante :

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\package.ps1
```

## Régénérer les wallpapers artistiques

Les wallpapers art-directed peuvent être régénérés depuis les sources documentées dans `source-images\art-directed` :

```powershell
python -m pip install Pillow
python tools\generate_wallpapers.py
.\package.ps1
```

Le générateur produit trois cadrages 16:9 par variante, avec une colorimétrie dédiée et une zone gauche assombrie ou éclaircie pour préserver la lisibilité des icônes.

## Sources des photographies

Les wallpapers utilisent des photographies provenant d'Unsplash et de Wikimedia Commons, puis recadrées et colorisées localement. Les fichiers produits dans `wallpapers\` sont des créations dérivées du projet ; ils ne sont pas les fichiers originaux téléchargés. Le détail des sources, licences et variantes est conservé dans [`source-images/art-directed/SOURCES.json`](source-images/art-directed/SOURCES.json).

- [Brutalist concrete building in park](https://unsplash.com/photos/brutalist-concrete-building-in-park-lvVGWsmbFro), Mattia Revelant.
- [Brutalist concrete apartment building with balconies](https://unsplash.com/photos/brutalist-concrete-apartment-building-with-balconies-ShffXM6u-jo), Kristina Latypova.
- [Concrete brutalist architecture with a covered walkway](https://unsplash.com/photos/concrete-brutalist-architecture-with-a-covered-walkway-W99h5_eIHNw), Julia Taubitz.
- [Concrete brutalist architecture with stairs and columns](https://unsplash.com/photos/concrete-brutalist-architecture-with-stairs-and-columns-WLh77OQU1xI), Julia Taubitz.

Les photographies restent soumises à la [Unsplash License](https://unsplash.com/license). Les crédits des photographes sont conservés avec les liens ci-dessus ; la licence du code, des fichiers `.theme`, des scripts et des créations produites par ce dépôt est distincte.

## Variantes

| Fichier | Direction |
| --- | --- |
| `RedStar-Forge-Dark.theme` | REDSTAR-Forge sombre, chaleureux et industriel |
| `RedStar-Forge-Light.theme` | Papier d'affiche clair et constructiviste |
| `RedStar-Dark.theme` | Noir éditorial et rouge signalétique |
| `RedStar-Light.theme` | Gris papier, blanc et rouge vif |

## Licence

MIT, conformément au projet VS Code RedStar.

## Audit et amélioration

Le processus de référence pour auditer, améliorer, valider et publier les thèmes est décrit dans [`THEME-AUDIT-PROMPT.md`](THEME-AUDIT-PROMPT.md).

La direction artistique et le processus de sélection des wallpapers sont détaillés dans [`IMAGE-DIRECTION-PROMPT.md`](IMAGE-DIRECTION-PROMPT.md).
