# Minecraft 26.3 – Beau & Fluide

Un pack **Fabric 26.3** prêt à l'emploi : shaders, vue très lointaine avec Distant Horizons, textures Faithful 32x et animations, tout en restant **fluide pour jouer et streamer**.

Calibré sur une RTX 2070, un Ryzen 7 2700X et 16 Go de RAM : environ **100 FPS en shaders HIGH** avec environ 3000 blocs de vue.

> Le pack ne contient **aucun fichier de mod ni de pack de textures**. Plusieurs auteurs interdisent la redistribution, donc l'installateur télécharge chaque fichier **directement depuis Modrinth** et vérifie son empreinte SHA-512. Tu obtiens exactement les mêmes versions, légalement.

---

## Installation (2 minutes)

### Prérequis
- Un launcher avec une version **Fabric 26.3** (Fabric Loader **0.19.5** ou plus récent). Exemples : TLauncher (version « Fabric 26.3 »), le launcher officiel avec l'installateur Fabric, Prism Launcher ou Modrinth App.
- Lance cette version **une fois** puis ferme le jeu, pour que son dossier existe.

Télécharge le dépôt depuis la page **Releases**, ou avec le bouton vert **Code → Download ZIP**, puis dézippe-le n'importe où. **Ferme Minecraft** avant d'installer.

### Windows
1. Double-clique sur **`install.bat`**.
2. Choisis le dossier du jeu dans la liste. Avec TLauncher, c'est en général `...\.minecraft\versions\<ta version Fabric>`.
3. Lance ta version Fabric 26.3. C'est fini.

### macOS / Linux
Ouvre un terminal dans le dossier dézippé, lance la commande ci-dessous, puis choisis le dossier du jeu :
```bash
bash install.sh
```
Le dossier du jeu est par défaut `~/Library/Application Support/minecraft` sur macOS et `~/.minecraft` sur Linux.

### Bon à savoir
- L'installateur **sauvegarde d'abord** tes anciens `mods`, `config` et `options.txt` dans un dossier `backup-<date>`.
- Pour garder tes propres touches et réglages vidéo : `install.bat -KeepOptions` (Windows) ou `bash install.sh --keep-options` (macOS / Linux).

### Avec Modrinth App ou Prism Launcher (tous systèmes)
Glisse le fichier **`Minecraft-26.3-Beau-et-Fluide.mrpack`** dans le launcher. Il crée l'instance tout seul.

---

## Vitrine : voir tout le pack en une commande
Le datapack **`vitrine-datapack`** construit une zone d'exposition d'environ 40×40 blocs. Chaque élément du pack y a sa section, avec un panneau flottant : verre connecté, lanternes 3D, interfaces colorées, cultures, animaux et monstres animés, armures ornées, feu, et bassin pour les reflets du shader.

1. Crée un monde en **Créatif**, avec les **commandes activées**.
2. Copie le dossier `vitrine-datapack` dans `saves/<ton monde>/datapacks/` (ou glisse `vitrine-datapack.zip` dans l'écran **Packs de données** à la création du monde).
3. En jeu, tape `/reload`, place-toi sur un terrain plat, puis tape `/function vitrine:construire`. La vitrine se construit devant toi, vers le sud.

`/function vitrine:reconstruire` refait la vitrine au même endroit. Tu reçois aussi trois armures ornées pour voir Visual Armor Trims dans l'inventaire. Pour tester Particle Rain : `/weather rain`.

---

## Touches

| Touche | Action |
|---|---|
| **F** (maintenir) | Zoom (la molette ajuste le zoom) |
| **V** | Échanger l'objet de la main secondaire (remplace F) |
| **J** | Freecam (caméra libre) |
| **K** | Activer / désactiver les shaders |
| **R** | Recharger le shader |
| **F11** | Plein écran |
| **Échap → Flashback** | Démarrer ou arrêter l'enregistrement d'un replay |

---

## Ce que contient le pack, et à quoi ça sert

### Performance (le moteur)
| Mod | Rôle |
|---|---|
| **Sodium** | Remplace le moteur de rendu de Minecraft. FPS multipliés par 2 à 3. |
| **Lithium** | Optimise la logique du jeu (IA, physique, chunks) sans changer le gameplay. |
| **FerriteCore** | Réduit fortement la RAM utilisée. |
| **ImmediatelyFast** | Accélère l'affichage de l'interface, du texte et des entités. |
| **Entity Culling** | N'affiche pas les mobs et coffres cachés derrière des murs. |

### Graphismes
| Élément | Rôle |
|---|---|
| **Iris** | Permet d'utiliser des shaders avec Sodium. |
| **Complementary Reimagined** *(shader)* | Lumière, ombres, eau et ciel magnifiques, en gardant le style Minecraft. Profil **HIGH**, distance des ombres réduite à 160 pour gagner des FPS. |
| **Distant Horizons** | Affiche le paysage très loin (192 chunks, environ 3000 blocs) grâce à des versions simplifiées du terrain. Compatible avec le shader. |
| **Continuity** | Textures connectées : verre sans bordures, bibliothèques et autres. Utilisé par Faithful. |
| **EMF + ETF** | Permettent les modèles et textures animés ou variés des mobs (nécessaires pour Fresh Animations). |
| **3D Skin Layers** | Les couches de ton skin s'affichent en relief 3D. |
| **Particle Rain** | Une pluie et une neige bien plus belles, avec des éclaboussures. |

### Packs de ressources (du plus prioritaire au moins prioritaire)
| Pack | Rôle |
|---|---|
| **Recolourful Containers GUI + HUD** | Interfaces colorées : chaque coffre, four ou alambic a sa couleur. |
| **Low On Fire** | Les flammes prennent moins de place à l'écran quand tu brûles. |
| **Visual: Armor Trims** | On voit les ornements d'armure sur l'icône dans l'inventaire. |
| **Better Lanterns** | Lanternes en 3D, plus détaillées. |
| **Fancy Crops** | Cultures plus jolies et en relief. |
| **Fresh Animations** | Les mobs clignent des yeux, respirent et bougent de façon naturelle. |
| **Faithful 32x** | Les textures vanilla, deux fois plus détaillées. La base du pack. |
| **Glass Pane Culling Fix** *(intégré à Continuity)* | Corrige les faces internes des vitres connectées. |

### Pour les vidéos et les lives
| Mod | Rôle |
|---|---|
| **Flashback** | Enregistre tes sessions pour les rejouer ensuite avec une caméra libre et faire des plans cinématiques, avec les shaders. |
| **Zoomify** | Zoom fluide façon OptiFine. |
| **Freecam** | Caméra libre pour filmer tes constructions. |

### Ambiance
| Mod | Rôle |
|---|---|
| **AmbientSounds** | Sons d'ambiance selon le biome, l'heure et la météo (forêt, grottes, océan…). |

### Bibliothèques (nécessaires, rien à faire)
**Fabric API**, **Fabric Language Kotlin** (pour Zoomify), **YACL** (menus de config), **CreativeCore** (pour AmbientSounds), **Mod Menu** (bouton « Mods » pour configurer chaque mod).

---

## Réglages appliqués (et pourquoi)

| Réglage | Valeur | Pourquoi |
|---|---|---|
| Distance de rendu vanilla | 8 chunks | Distant Horizons prend le relais au-delà, ce qui fait gagner beaucoup de FPS. |
| Distance de simulation | 8 chunks | Moins de calcul pour le processeur. |
| Distant Horizons | 192 chunks, 6 threads | Vue très lointaine, en laissant de la marge au processeur (pour OBS). |
| Shader | HIGH, ombres à 160 | Presque aucune différence visible avec 192, environ 10 à 15 % de FPS en plus. |
| FPS max / VSync | Illimité / désactivée | Le maximum de FPS. |
| Plein écran | Sans bordure | Alt+Tab instantané et capture OBS fiable. |

**RAM conseillée** dans le launcher : **6 à 8 Go** (sur un PC avec 16 Go).

---

## Conseils pour streamer ou enregistrer (OBS)
- **Enregistrement YouTube :** encodeur NVENC HEVC, CQP 18 à 20, 1080p60, format MKV (puis Fichier → Remuxer en MP4).
- **Live YouTube :** NVENC H.264, CBR 6000 à 9000 kbps, images clés toutes les 2 s, preset P5.
- Source **« Capture de jeu »**, et lance OBS en **administrateur**.
- **Panneau de configuration NVIDIA** → Gérer les paramètres 3D → Paramètres de programme → ajoute le `javaw.exe` utilisé par le jeu, puis règle **Performances maximales**, **VSync désactivée** et **Faible latence activée**.

---

## Dépannage

| Problème | Solution |
|---|---|
| Crash « incompatible with tlskincape » | TLauncher réinstalle son mod de skin. Dans TLauncher, **décoche l'option skins TL** pour cette version, puis supprime `tl_skin_cape_*.jar` du dossier `mods`. |
| Crash « Could not find adapter 'kotlin' » | Fabric Language Kotlin manque. Relance `install.bat`. |
| Deux versions de Fabric API dans `mods` | Garde la plus récente et supprime l'autre. |
| FPS trop bas | Options → Vidéo → Shader Packs → Paramètres du shader → profil **MEDIUM**. Ou baisse Distant Horizons à 128 (bouton DH dans les options vidéo). |
| Lent au premier lancement d'un monde | Normal : Distant Horizons génère le paysage lointain, puis ça se stabilise. |
| Revenir en arrière | Remets le contenu du dossier `backup-<date>` à sa place. |

---

## Crédits
Tous les mods, packs et shaders appartiennent à leurs auteurs respectifs et sont téléchargés depuis leur page officielle Modrinth (liens dans `manifest.json`). Ce dépôt ne contient que des fichiers de configuration et un script d'installation. Soutiens les créateurs sur leurs pages.
