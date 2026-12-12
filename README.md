# Sky Rush

Jeu de parkour en cubes, en 3D dans le navigateur (three.js) : cours et saute de pilier en pilier au-dessus de la lave, dans une forêt d'automne.
*A blocky 3D parkour game for the browser: run and jump from pillar to pillar over lava through an autumn forest.*

**▶ Jouer / Play :** https://createurbloxiastudiovideoia.github.io/sky-rush/

- 12 niveaux, points de sauvegarde, gemmes, chrono et 1 à 3 étoiles
- Ordinateur (clavier + souris **ou manette**) et mobile (joystick tactile)
- **Application Android (APK)** : https://github.com/CreateurBloxiaStudioVideoia/sky-rush/releases/latest/download/SkyRush.apk
- Français / English
- SDK intégrés : CrazyGames, Playgama, GameDistribution, GameMonetize

## Dossiers
| Dossier | Contenu |
|---|---|
| `www/` | le jeu (index.html, moteur three.js, polices) et la page de confidentialité |
| `scripts/build-portals.sh` | fabrique un zip par portail |
| `scripts/build-single.py` | version CrazyGames en un seul fichier |
| `.github/workflows/` | fabrication automatique des zips et publication de la page du jeu |

Les zips sont téléchargeables dans l'onglet **Actions** → dernier passage de « Portails web » → *Artifacts*.
Pour GameDistribution / GameMonetize, ajouter les identifiants du jeu dans *Settings → Variables* : `SR_GD_ID`, `SR_GM_ID`.

Polices : Lilita One et Nunito (SIL Open Font License). Moteur : three.js (MIT).
