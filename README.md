# Sky Rush

Jeu de parkour en cubes, en 3D dans le navigateur (three.js) : cours et saute de pilier en pilier au-dessus de la lave, dans une forêt d'automne.
*A blocky 3D parkour game for the browser: run and jump from pillar to pillar over lava through an autumn forest.*

**▶ Jouer / Play :** https://createurbloxiastudiovideoia.github.io/sky-rush/

- 2 mondes, 24 niveaux : la Forêt d'automne (lave) et les Îles célestes (trampolines, blocs fragiles, blocs magiques)
- Points de sauvegarde, gemmes, chrono et 1 à 3 étoiles, 7 tenues à débloquer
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

## Achats intégrés (application Android uniquement)
| Produit (ID Play Console) | Type | Contenu |
|---|---|---|
| `skyrush_pass` | non consommable | Monde 2 + les 7 tenues |
| `skyrush_skins` | non consommable | 5 tenues (chevalier, astronaute, pirate, robot, légende dorée) |

Sur le web (portails, itch.io), il n'y a aucun achat : le monde 2 se débloque en finissant le monde 1 et les tenues avec les étoiles.
