<div align="center">

# 🌄 Minecraft Settings 26.3

**Shaders · Vue à 3000 blocs · Textures HD · Mobs animés**
<br>
Pensé pour **jouer et streamer** sans sacrifier les FPS.

![Minecraft](https://img.shields.io/badge/Minecraft-26.3-62B47A?style=for-the-badge)
![Fabric](https://img.shields.io/badge/Fabric-0.19.5-DBB68B?style=for-the-badge)
![Mods](https://img.shields.io/badge/Mods-22-5865F2?style=for-the-badge)
![Packs](https://img.shields.io/badge/Packs-7-E67E22?style=for-the-badge)
![OS](https://img.shields.io/badge/Windows%20·%20macOS%20·%20Linux-gray?style=for-the-badge)

</div>

---

## ⚡ Installation en 3 étapes

> **Avant de commencer :** il te faut une version **Fabric 26.3** dans ton launcher (TLauncher, launcher officiel, Prism…). Lance-la **une fois**, puis **ferme le jeu**.

| | Étape | Comment |
|:-:|---|---|
| **1** | 📥 **Télécharger** | Bouton vert **`<> Code`** → **Download ZIP**, puis dézippe |
| **2** | ▶️ **Installer** | 🪟 **Windows** : double-clic sur **`install.bat`**<br>🍎🐧 **macOS / Linux** : `bash install.sh` dans un terminal |
| **3** | 🎮 **Jouer** | Choisis ton dossier de jeu dans la liste, puis lance Fabric 26.3 |

C'est tout. L'installateur **sauvegarde d'abord tes anciens fichiers** dans un dossier `backup-<date>`, puis télécharge tout depuis Modrinth (et GitHub pour CraftSync) et applique les réglages.

### 🐢 PC modeste ou Mac ? Prends la version Low

Même pack, mêmes shaders, réglé pour tourner sur un portable ou un Mac (testé sur un MacBook Pro M3 avec 8 Go).

| | Version normale | Version Low |
|---|---|---|
| 🪟 Windows | `install.bat` | **`install-low.bat`** |
| 🍎🐧 macOS / Linux | `bash install.sh` | **`bash install.sh --low`** |
| 📦 Prism / Modrinth App | `MinecraftSettings-26.3.mrpack` | **`MinecraftSettings-26.3-Low.mrpack`** |

<details>
<summary>🔧 <b>Ce qui change dans la version Low</b></summary>

<br>

| Réglage | Normal | Low | Pourquoi |
|---|---|---|---|
| [RenderScale](https://modrinth.com/mod/renderscale) | – | Shaders calculés à **50 %** | Le plus gros gain : 4× moins de pixels à calculer, interface toujours nette |
| Textures | Faithful 32x | [Vanilla Experience+](https://modrinth.com/resourcepack/vanilla-exp) (16x) | 4× moins de mémoire. Faithful reste installé, activable dans les packs |
| Shader | HIGH, ombres 160 | **MEDIUM**, ombres 128 | Même rendu, ombres un peu moins fines |
| Distant Horizons | 192 chunks, 6 threads | **64 chunks** (~1000 blocs), **2 threads** | Laisse le processeur au jeu |
| Distance de rendu | 8 chunks | **6 chunks** | Distant Horizons prend le relais |

**Ajuster la netteté :** Options → Vidéo → **RenderScale** → *Shader scale factor*. Monte à `0.6`–`0.7` si c'est flou, descends à `0.4` si ça rame. Sans shaders (touche <kbd>K</kbd>), l'image repasse en pleine résolution.

**Mémoire :** donne **4 Go** à Minecraft (launcher → Configurations → Plus d'options → `-Xmx4G`), et ferme Chrome avant de jouer si tu n'as que 8 Go.
</details>

<details>
<summary>💡 <b>Tu utilises Prism Launcher ou Modrinth App ?</b></summary>

<br>

Glisse simplement **`MinecraftSettings-26.3.mrpack`** dans le launcher. Il crée l'instance tout seul, rien d'autre à faire.
</details>

<details>
<summary>💡 <b>Garder tes propres touches et réglages vidéo</b></summary>

<br>

- Windows : `install.bat -KeepOptions`
- macOS / Linux : `bash install.sh --keep-options`
</details>

<details>
<summary>💡 <b>Installer à la main, sans script</b></summary>

<br>

Ouvre **[`LISTE.txt`](LISTE.txt)** : tous les fichiers y sont classés par dossier (`mods/`, `resourcepacks/`, `shaderpacks/`) avec leur lien de téléchargement. Copie ensuite le contenu de `overrides/` dans ton dossier de jeu.
</details>

---

## 🎮 Les touches

| Touche | Action |
|:-:|---|
| <kbd>F</kbd> | 🔍 **Zoom** (maintenir, la molette règle le zoom) |
| <kbd>V</kbd> | 🤚 Échanger l'objet de la main secondaire |
| <kbd>J</kbd> | 🎥 **Freecam** (caméra libre) |
| <kbd>K</kbd> | ✨ Activer / désactiver les shaders |
| <kbd>F11</kbd> | 🖥️ Plein écran |
| <kbd>Échap</kbd> → **Flashback** | ⏺️ Enregistrer un replay |

---

## ✨ Ce que tu obtiens

<table>
<tr>
<td width="50%" valign="top">

### 🌅 Graphismes
- **Shader Complementary** : lumière, ombres, eau et ciel réalistes
- **Distant Horizons** : tu vois jusqu'à environ **3000 blocs**
- **Faithful 32x** : textures vanilla, deux fois plus détaillées
- **Verre connecté**, sans bordures
- **Pluie et neige** bien plus belles

</td>
<td width="50%" valign="top">

### 🐄 Vie & ambiance
- **Mobs animés** : ils clignent des yeux, respirent, tournent la tête
- **Skin en 3D**
- **Sons d'ambiance** selon le biome
- **Cultures, lanternes et armures** retravaillées
- **Interfaces colorées** pour les coffres, fours…

</td>
</tr>
<tr>
<td valign="top">

### 🚀 Performance
- **Sodium** : FPS ×2 à ×3
- **Lithium, FerriteCore, ImmediatelyFast, Entity Culling** : moins de RAM, moins de calcul
- Environ **100 FPS en shaders HIGH** sur une RTX 2070

</td>
<td valign="top">

### 🎬 Pour YouTube & Twitch
- **Flashback** : rejoue ta session et fais des plans cinématiques
- **Zoomify** : zoom fluide façon OptiFine
- **Freecam** : filme tes constructions
- **Feu discret à l'écran** quand tu brûles

</td>
</tr>
</table>

---

## 🏛️ La vitrine : tout voir en une commande

Un datapack construit une **zone d'exposition** avec chaque élément du pack, et un panneau explicatif au-dessus de chacun.

1. Crée un monde en **Créatif** avec les **commandes activées**.
2. Glisse **`vitrine-datapack.zip`** dans l'écran **Packs de données** à la création du monde.<br>
   Ou copie le dossier `vitrine-datapack` dans `saves/<ton monde>/datapacks/`.
3. En jeu : `/reload`, puis place-toi sur un terrain plat et tape :

```
/function vitrine:construire
```

La vitrine apparaît devant toi, vers le sud. Pour la refaire au même endroit : `/function vitrine:reconstruire`. Pour voir la pluie : `/weather rain`.

---

## ☁️ Tes mondes sur tous tes PC

**[CraftSync](https://github.com/vassilidev/CraftSync)** garde tes mondes solo identiques sur tous tes ordinateurs, grâce à un dépôt GitHub **privé** sur ton compte.

1. Ouvre **Solo**, puis clique sur le **nuage ☁** en haut à droite.
2. Suis le guide : il t'aide à connecter GitHub, une seule fois par PC.
3. Clique sur **Synchroniser** à côté d'un monde. Il est envoyé à chaque sauvegarde, et l'autre PC récupère la dernière version avant que tu joues.

Sur un nouveau PC : nuage ☁ → **Récupérer une map**. Rien n'est jamais écrasé : si un monde a été joué sur deux PC sans synchro, le mod te demande laquelle continuer et garde l'autre comme un monde à part.

---

## 📦 Le détail du pack

<details>
<summary><b>🚀 Performance</b> (5 mods)</summary>

<br>

| Mod | À quoi il sert |
|---|---|
| [Sodium](https://modrinth.com/mod/sodium) | Nouveau moteur de rendu, FPS ×2 à ×3 |
| [Lithium](https://modrinth.com/mod/lithium) | Optimise l'IA, la physique et les chunks, sans changer le gameplay |
| [FerriteCore](https://modrinth.com/mod/ferrite-core) | Réduit fortement la RAM utilisée |
| [ImmediatelyFast](https://modrinth.com/mod/immediatelyfast) | Accélère l'affichage de l'interface et des entités |
| [Entity Culling](https://modrinth.com/mod/entityculling) | N'affiche pas ce qui est caché derrière les murs |
</details>

<details>
<summary><b>🌅 Graphismes</b> (7 mods + 1 shader)</summary>

<br>

| Élément | À quoi il sert |
|---|---|
| [Iris](https://modrinth.com/mod/iris) | Permet d'utiliser des shaders avec Sodium |
| [Complementary Reimagined](https://modrinth.com/shader/complementary-reimagined) | Le shader. Profil **HIGH**, ombres à 160 pour gagner des FPS |
| [Distant Horizons](https://modrinth.com/mod/distanthorizons) | Vue lointaine (192 chunks, environ 3000 blocs), compatible avec le shader |
| [Continuity](https://modrinth.com/mod/continuity) | Textures connectées (verre, bibliothèques…) |
| [EMF](https://modrinth.com/mod/entity-model-features) + [ETF](https://modrinth.com/mod/entitytexturefeatures) | Modèles et textures animés des mobs |
| [3D Skin Layers](https://modrinth.com/mod/3dskinlayers) | Ton skin en relief |
| [Particle Rain](https://modrinth.com/mod/particle-rain) | Pluie et neige réalistes |
</details>

<details>
<summary><b>🎨 Packs de ressources</b> (7 packs, du plus prioritaire au moins prioritaire)</summary>

<br>

| # | Pack | À quoi il sert |
|:-:|---|---|
| 1 | [Recolourful Containers](https://modrinth.com/resourcepack/recolourful-containers-gui) | Une couleur d'interface par conteneur |
| 2 | [Low On Fire](https://modrinth.com/resourcepack/low-on-fire) | Flammes plus discrètes à l'écran |
| 3 | [Visual: Armor Trims](https://modrinth.com/resourcepack/visual-armor-trims) | Ornements visibles sur les icônes d'armure |
| 4 | [Better Lanterns](https://modrinth.com/resourcepack/better-lanterns) | Lanternes en 3D |
| 5 | [Fancy Crops](https://modrinth.com/resourcepack/fancy-crops) | Cultures en relief |
| 6 | [Fresh Animations](https://modrinth.com/resourcepack/fresh-animations) | Mobs animés naturellement |
| 7 | [Faithful 32x](https://modrinth.com/resourcepack/faithful-32x) | La base : textures vanilla en HD |
| – | Glass Pane Culling Fix | Inclus dans Continuity, corrige l'intérieur des vitres |
</details>

<details>
<summary><b>🎬 Vidéo & ambiance</b> (4 mods)</summary>

<br>

| Mod | À quoi il sert |
|---|---|
| [Flashback](https://modrinth.com/mod/flashback) | Replays et plans cinématiques, avec les shaders |
| [Zoomify](https://modrinth.com/mod/zoomify) | Zoom fluide |
| [Freecam](https://modrinth.com/mod/freecam) | Caméra libre |
| [AmbientSounds](https://modrinth.com/mod/ambientsounds) | Sons d'ambiance selon le biome, l'heure et la météo |
</details>

<details>
<summary><b>☁️ Sauvegarde</b> (1 mod)</summary>

<br>

| Mod | À quoi il sert |
|---|---|
| [CraftSync](https://github.com/vassilidev/CraftSync) | Tes mondes solo synchronisés entre tes PC, via un dépôt GitHub privé |
</details>

<details>
<summary><b>📚 Bibliothèques</b> (5 mods, nécessaires, rien à faire)</summary>

<br>

[Fabric API](https://modrinth.com/mod/fabric-api) · [Fabric Language Kotlin](https://modrinth.com/mod/fabric-language-kotlin) · [YACL](https://modrinth.com/mod/yacl) · [CreativeCore](https://modrinth.com/mod/creativecore) · [Mod Menu](https://modrinth.com/mod/modmenu)
</details>

<details>
<summary><b>⚙️ Les réglages appliqués, et pourquoi</b></summary>

<br>

| Réglage | Valeur | Pourquoi |
|---|---|---|
| Distance de rendu | 8 chunks | Distant Horizons prend le relais au-delà, gros gain de FPS |
| Distance de simulation | 8 chunks | Moins de calcul pour le processeur |
| Distant Horizons | 192 chunks, 6 threads | Vue très lointaine, avec de la marge pour OBS |
| Shader | HIGH, ombres 160 | Rendu presque identique, 10 à 15 % de FPS en plus |
| FPS / VSync | Illimité / Off | Le maximum de fluidité |
| Plein écran | Sans bordure | Alt+Tab instantané, capture OBS fiable |

💾 **RAM conseillée dans le launcher : 6 à 8 Go** (sur un PC avec 16 Go).
</details>

---

## 🎥 Streamer ou enregistrer avec OBS

| | Enregistrement YouTube | Live YouTube / Twitch |
|---|---|---|
| **Encodeur** | NVENC HEVC | NVENC H.264 |
| **Qualité** | CQP 18 à 20 | CBR 6000 à 9000 kbps |
| **Format** | MKV, puis Remuxer en MP4 | Images clés : 2 s, preset P5 |
| **Image** | 1080p · 60 i/s | 1080p · 60 i/s |

- Source **« Capture de jeu »**, et lance OBS **en administrateur**.
- **Panneau NVIDIA** → Gérer les paramètres 3D → ajoute le `javaw.exe` du jeu, puis règle **Performances maximales**, **VSync Off** et **Faible latence On**.

---

## 🛠️ Un souci ?

<details>
<summary><b>Crash « incompatible with tlskincape »</b> (TLauncher)</summary>

<br>

TLauncher réinstalle son mod de skin à chaque lancement. Dans TLauncher, **décoche l'option skins TL** pour cette version, puis supprime `tl_skin_cape_*.jar` du dossier `mods`.
</details>

<details>
<summary><b>Crash « Could not find adapter 'kotlin' »</b></summary>

<br>

Il manque Fabric Language Kotlin. Relance l'installateur.
</details>

<details>
<summary><b>Pas assez de FPS</b></summary>

<br>

- Options → Vidéo → Shader Packs → Paramètres du shader → profil **MEDIUM**.
- Ou baisse Distant Horizons à 128 chunks (bouton DH dans les options vidéo).
- Au premier lancement d'un monde, c'est normal que ça rame un peu : Distant Horizons génère le paysage lointain.
</details>

<details>
<summary><b>Revenir à mon ancienne config</b></summary>

<br>

Remets le contenu du dossier `backup-<date>` (dans ton dossier de jeu) à sa place.
</details>

---

<div align="center">

### ❤️ Crédits

Tous les mods, packs et shaders appartiennent à leurs auteurs.
<br>
Ce dépôt ne contient **que des réglages et un installateur** : chaque fichier est téléchargé depuis sa page officielle (**Modrinth**, ou **GitHub** pour CraftSync), avec une empreinte vérifiée.
<br>
**Soutiens les créateurs sur leurs pages !**

</div>
