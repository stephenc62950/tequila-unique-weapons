# Armes uniques pour Tequila (VISE)

Les 130 armes uniques de GTA VI : 128 sur la carte, plus les 2 de l'édition Ultimate, sans lieu. Mod pour les lanceurs qui chargent VISE, testé avec Tequila, VISE 1.2.2 et la version 1.0.2.1 du jeu. Il ne contient aucun fichier du jeu et n'est lié ni à Rockstar Games ni à Take-Two.

## Installation

1. Lanceur Tequila : **Mods → Installed**, activer **VISE**.
2. Télécharger et extraire le zip de la [dernière version](https://github.com/stephenc62950/tequila-unique-weapons/releases/latest).
3. Jeu fermé, copier `unique_weapons.luau` **et le dossier `unique_weapons`** (les icônes) dans `native\scripts` (rendu natif) ou `scripts` (rendu classique).
4. En jeu, ouvrir le menu VISE, puis **Extensions & Custom Menus → Armes uniques**.

## Icônes

| Icône | Sens |
|---|---|
| Pistolet jaune sans fond | arme unique à trouver (au sol, mission, repaire, événement) |
| Fond violet | en vente en armurerie classique |
| Fond jaune | en vente en armurerie premium |
| Fond vert clair | en vente dans un magasin de chasse |
| Fond bleu | en vente chez un prêteur sur gages |
| Fond vert avec coche | récupérée |

Toutes les armes s'affichent directement sur la carte, sans filtre par catégorie : avec six lignes de filtre ajoutées, le jeu plantait à l'ouverture de la carte (VISE 1.2.1). `python tools/icons.py` redessine les icônes.

## Obtention sous le curseur

Sur la carte ouverte, placer le curseur sur une arme affiche une fiche en bas de l'écran : nom, moyen de l'obtenir, mention « manquable » ou « récupérée ». Il faut la version 1.0.2.1 du jeu ; sur une autre, le reste du mod fonctionne sans les fiches. Les 2 armes sans position ont leur texte dans le menu « récupérées ».

Pour corriger un texte : modifier `tools/obtention.txt`, puis `python tools/genluau.py tools/weapons.rs tools/tpl.luau unique_weapons.luau tools/obtention.txt`.

## En jeu

- Les 15 armes les plus proches, avec distance et moyen de les obtenir ; en choisir une règle le GPS.
- Les armes déjà obtenues dans le jeu, même vendues depuis, sont cochées et passent à l'icône verte ; un réglage permet de les masquer. Une coche retirée à la main reste retirée.
- Les coches sont communes à toutes les sauvegardes : `scripts/.data/unique_weapons.json`, à supprimer jeu fermé pour repartir de zéro.

## Crédits

Licence GPL-3.0 (`LICENSE`).

- Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) : identifiants des armes. Voir `NOTICE-save-garage`. Ce mod n'est pas Save Garage et n'est pas soutenu par NotHGM.
- Leonida-Map-Tracker (https://github.com/dimouch-design/Leonida-Map-Tracker) : détection par l'inventaire.
- CompletionistVI (https://github.com/bigFloofster/completionistVI, MIT) : la statistique « collecté » du jeu.
- Viced.gg (https://viced.gg/interactive-map) : position de Bae-Luxe's Bat, Bae-Luxe's W-10, Roxy's W-10, Dumpster K17 MCD, Mister Mangrove Laird 350, Cold War 556 et Brainwasher 1922.
- Positions : LeonidaInteractiveMap (MapGenie), gta6map.io, Gamersky. Types d'armurerie : Gamersky.
- LeonidaCollectibles (https://github.com/GiggleX/LeonidaCollectibles, GPL-3.0) : adresses du repère sélectionné sur la carte.
- Moyens d'obtention : vérifiés avec PowerPyx, All Things How, MapGenie et Gamersky.
- VISE (https://github.com/letilav0/VISE).
