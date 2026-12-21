# Dictée — Édition Christus

Application Android d'entraînement à la dictée et à l'orthographe pour les élèves de **3e** (BEPC), créée et personnalisée par **Tinsou Christ alias Christus**, élève en **Terminale A2 (TLE A2)** au **Collège Catholique Notre Dame de Toute Grâce (CCA)**.

- 📱 Package : `com.christus.dictee` (autonome, cohabite avec l'appli originale)
- 🎨 Design : thème « Nuit d'Abyssinie » — violet abyssal + ambre incandescent, dock de navigation flottant, polices Unbounded & Manrope
- 🛠 Version : 1.0 (code 100)

## 📂 Structure du projet

```
Dictee-Christus/
├── projet/        → projet apktool complet (manifest, smali, ressources, assets web)
│   ├── AndroidManifest.xml
│   ├── apktool.yml
│   ├── assets/public/   → interface de l'appli (HTML/CSS/JS modifiable facilement)
│   │   ├── index.html, styles.css, app.js, correction.js, christus.js
│   │   ├── data.js          → dictées (id, titre, niveau, découpage en groupes de mots)
│   │   ├── regles/          → 110 leçons : orthographe, homophones, accords, conjugaison…
│   │   ├── vocabulaire/     → thèmes de vocabulaire
│   │   ├── audio/           → voix enregistrées des dictées
│   │   └── fonts/           → Unbounded + Manrope (woff2, hors ligne)
│   ├── res/             → icônes, splash screens, couleurs
│   └── smali*/          → code natif compilé (rarement à modifier)
├── scripts/       → scripts de génération de l'identité visuelle (Python)
│   ├── gen_icons.py     → icônes launcher (legacy + adaptatives) et splash screens
│   └── dl_fonts.py      → téléchargement des polices Google Fonts (latin)
└── apercu/        → captures d'écran du nouveau design
```

## ✏️ Contenus modifiés par rapport à l'original (Dicta v0.15)

1. **Package renommé** : `net.atikanhub.dicta` → `com.christus.dictee` (manifest, smali, Capacitor, FileProvider, custom URL scheme)
2. **Nom de l'appli** : « Dictée » partout
3. **Design 100 % réécrit** (`assets/public/styles.css`) : palette nuit violette/ambre, dock flottant en pilule, boutons dégradés, verre fumé, feuille de dictée « ardoise nocturne », thème clair crème/ambre
4. **Nouvelles polices** embarquées (Unbounded + Manrope, variables, hors ligne)
5. **Nouvelle icône** (micro ambre + arcs violets) : legacy, ronde et adaptatives (tous les densités) + **nouveaux splash screens** (portrait, paysage, mode nuit)
6. **Carte « À propos »** (module `christus.js`) : créateur, classe, école, liens WhatsApp et Gmail
7. **Statistiques externes retirées** (GoatCounter) — l'appli ne communique plus avec le serveur du développeur original
8. `android:debuggable` retiré ; versionCode 100, versionName 1.0

## 🔨 Recompiler l'APK

Prérequis : Java 17+, apktool 2.10+, uber-apk-signer (ou apksigner).

```bash
# 1. Compilation
java -jar apktool.jar b projet -o Dictee-build.apk

# 2. Alignement + signature (génère une clé de debug automatiquement)
java -jar uber-apk-signer.jar -a Dictee-build.apk --out signed/

# → signed/Dictee-build-aligned-debugSigned.apk : prêt à installer
```

## 📝 Ajouter une dictée

Ouvrir `projet/assets/public/data.js` et copier un bloc existant de `window.DICTEES` :
`id`, `titre`, `niveau` ('Facile', 'Moyen', 'BEPC'), `tableau` (mots difficiles affichés avant), puis `phrases` : chaque phrase découpée en groupes de 2 à 4 mots (ne jamais séparer un auxiliaire de son participe, un déterminant de son nom ou une liaison).

## ⚠️ Installation

Comme l'APK n'est pas signé avec la clé du développeur original, il faut **désinstaller l'appli originale** avant d'installer cette version.

## 📄 Note de droits

Ce projet est une modification d'une application existante, réalisée à des fins éducatives et d'usage personnel/scolaire. Les contenus pédagogiques originaux restent la propriété de leurs auteurs. Ne pas redistribuer publiquement sans l'accord de l'auteur original.

## 📬 Contact

**Tinsou Christ (Christus)**
- WhatsApp : [wa.me/2250546841168](https://wa.me/2250546841168)
- Gmail : voldigoanos295@gmail.com
