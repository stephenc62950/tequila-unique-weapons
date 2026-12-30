-- Unique Weapons for VISE (Tequila and other VISE runners).
-- Every unique weapon of Leonida on the map, with an icon for the kind of shop that sells it
-- and a tick once Lucia or Jason owns it.
-- GPL-3.0. Data and credits: see README.md.

local GameUI = require("game_ui")
local MenuBridge = require("menu_bridge")

-- { kit id, name, x, y, how, price or mission, shop icon }; x and y are false without a place on the map.
local WEAPONS = {
    { 0xb1ac303b, "Assassin Nipper .38", -5550.5, -6741.4, "found" },
    { 0x8be3aa44, "Backdoor Hobo", -1110.2, 1325.0, "shop", 2780, "pawn" },
    { 0x65761b58, "Bae-Luxe's Bat", -704.2, 1020.0, "mission", "Cooties" },
    { 0x9b775a81, "Bae-Luxe's W-10", -844.9, -1544.0, "mission", "Photo/Shoot" },
    { 0x6dbbea37, "Basher Gorse 425", -6348.8, 3376.1, "shop", 1790, "pawn" },
    { 0x9d09b5d0, "Black Eagle Import Kalinga .50", -2612.0, 1391.1, "found" },
    { 0xd6856f41, "Black Eagle Import M306 TMR", -2609.5, 1371.9, "lucia" },
    { 0x5a297b68, "Brainwasher 1922", -5668.0, -1626.4, "found" },
    { 0xda248785, "Brian's 1922", -2320.0, -3425.0, "story" },
    { 0x4024a027, "Bruiser Super400", -1255.7, 627.7, "shop", 5930, "pawn" },
    { 0xdb02c2bc, "Buntosaurus Bat", -4460.4, 3908.5, "found" },
    { 0x818f19bc, "Caminos Signature K17", false, false, "edition" },
    { 0x6267136c, "Candy Suxxx Bat", -1052.0, -2674.0, "found" },
    { 0x24708d4a, "Cargo H&L .38", 884.1, -357.1, "found" },
    { 0x38065d83, "Chromium W-10", -780.8, 1708.1, "hideout" },
    { 0x7ac01354, "Chronic Vatra", -5285.6, -1221.9, "hideout" },
    { 0x2f1c94e7, "Clunker 556", -6525.0, 4332.2, "hideout" },
    { 0xd127a8df, "Cockroach Xtreme 556", -948.8, -938.9, "found" },
    { 0x62dd0d81, "Cold War 556", -5698.2, -1636.7, "found" },
    { 0xf7d3f9b2, "Conspiracist Type 9", -2391.8, 1170.0, "found" },
    { 0x51d3a2e9, "Convict Kalinga .50", -4975.8, 2005.1, "found" },
    { 0x5e50e4e2, "Copperheads W-14", -940.0, 6901.0, "found" },
    { 0x56d31b70, "Couch Potato Mustang .357", -6452.1, 3687.2, "found" },
    { 0xa9d4522f, "CPD Moreland 850", -6938.0, 198.0, "mission", "By Invitation Only" },
    { 0x9da186b7, "Crabshack VF5", -4001.2, -4134.9, "found" },
    { 0xd1f59b29, "Cruel Huntsman's SM-69", -3575.4, -4087.8, "found" },
    { 0xb8c92e0f, "Cursed Knife", 902.2, 6344.3, "found" },
    { 0x80cdcb78, "Darknite Drifter", -6751.2, 4034.0, "shop", 2420, "classic" },
    { 0x53371ed1, "Dazzler DW-9", -263.5, 1831.4, "shop", 3680, "premium" },
    { 0xa8151ff9, "Deadringer 1922", -2201.7, 7974.7, "found" },
    { 0x11a1b24a, "Dirty Drifter", -3900.2, 8388.9, "found" },
    { 0xd6587a06, "Donnie's H&L .38", -2686.0, -6056.0, "mission", "Don Gone" },
    { 0x50f88a6e, "Donnie's Knife", -5141.0, -1810.0, "story" },
    { 0xc40f3ec4, "Double Cross Vatra", -7511.3, -2419.8, "found" },
    { 0xec0bdc6a, "Drug Mule KZ-59", -7404.9, -5290.1, "found" },
    { 0x9e7557a0, "Dumpster K17 MCD", -1050.0, -1070.0, "event" },
    { 0x599a84fe, "Duval Signature ES9", false, false, "edition" },
    { 0x520e3438, "DWNPLY's K17", 1975.0, 1166.0, "mission", "Headliners" },
    { 0x4e1ccd51, "EJ's K17", -4779.6, 4914.4, "found" },
    { 0x0bfab262, "Eris Fresh DSG", -1692.4, -1825.7, "hideout" },
    { 0x02679e44, "Explorer's Knife", -4567.9, 2718.4, "found" },
    { 0x73196453, "FIB SM-69", 1681.5, 2318.9, "found" },
    { 0x79e5735b, "Final Chapter KVGA-12", -3025.7, 3972.7, "hideout" },
    { 0xe6e3a4e2, "Final Chapter Shortstraw", -2780.3, 4065.5, "hideout" },
    { 0x0369e5c7, "Fincredible Laird 350", -4851.5, -3380.0, "shop", 2000, "hunting" },
    { 0x1d0118bb, "Firebreak SM-69", -3161.9, 6976.9, "shop", 3890, "hunting" },
    { 0x9c1bf672, "Francisco's LMG 6", -1233.0, 1667.0, "mission", "VCIA Takedown" },
    { 0x879291fc, "Furry DW-9", 750.0, 558.0, "mission", "No Paws Clause" },
    { 0x64572c77, "Gil's Kalinga .50", -346.0, 1667.0, "mission", "Safe Word" },
    { 0x00e292b5, "GRX 556", -2326.3, 690.1, "hideout" },
    { 0xe2d331af, "Guardia Brothers FRA", -1137.2, 383.3, "hideout" },
    { 0x6856d78e, "Guardia Brothers VF5", -1549.6, 595.1, "hideout" },
    { 0x9ba43839, "Gun Nut SMS-01", -2772.0, -6495.0, "found" },
    { 0xa0bb0fa6, "Gutterball Moreland 850", -6373.9, 3232.8, "hideout" },
    { 0xec552a26, "Hellspawn Comshot 12", -4836.8, 5096.8, "event" },
    { 0x1fff4d15, "Honky Tonk Mustang .357", -1775.4, -2453.7, "shop", 3780, "premium" },
    { 0x0d6f81ae, "Hostile Super400", -4964.1, -2561.0, "hideout" },
    { 0x50b817d4, "Hunter's Laird 350", -2763.0, -3840.0, "event" },
    { 0xf80bfc1e, "IAA SMS-01", 1483.3, 2620.4, "found" },
    { 0xe96513dc, "Internal Affairs FF-SR", 1607.7, 2541.8, "found" },
    { 0x3761eb13, "Iron & Oak WCR1", -257.4, 1839.8, "shop", 1260, "premium" },
    { 0x811509a3, "Island Poacher FF-50", -2780.0, 8965.0, "event" },
    { 0xe7a27cdf, "Jack Sheepe H&L .38", -3297.5, 4243.3, "shop", 2260, "classic" },
    { 0xf2abae5d, "Killtelligence SM-69", -2787.0, 7381.0, "mission", "Veteran Hunted" },
    { 0xcfe4614a, "Kingfishers Akulus", -3493.0, -4519.6, "hideout" },
    { 0x639ca278, "Kingfishers Laird 350", -3024.8, -4113.4, "hideout" },
    { 0x0cb1ac53, "Kingfishers W-22", -4508.6, -4438.4, "hideout" },
    { 0x4cd636ac, "Kingpin Heathen", 481.4, 1216.0, "hideout" },
    { 0x60daf863, "Kolt & Associates 556", -6362.7, 4319.6, "hideout" },
    { 0x2734929a, "Kolt & Associates Vatra", -6504.4, 3555.2, "hideout" },
    { 0xc487db86, "La Polilla Negra KZ-59", -5394.0, -3114.2, "hideout" },
    { 0x9f65abb0, "La Polilla Negra VF-G1", -4574.1, -2942.8, "hideout" },
    { 0xdae3171d, "Little Cuba Hind", -1223.6, 140.8, "shop", 3570, "pawn" },
    { 0x555e2464, "Little Friend W-10", 1918.2, 415.5, "found" },
    { 0xf71dd6de, "Low Point Nipper .38", -1310.0, 442.0, "lucia" },
    { 0xb45b016e, "Lyle's H&L .38", -4006.0, 8300.4, "found" },
    { 0x3a6bbcfc, "Mahi Nipper .38", -2152.7, -5524.7, "shop", 1160, "classic" },
    { 0xd7979f08, "Marabunta Grande Hobo", -2513.0, -3614.0, "found" },
    { 0x6ff3db61, "Marabunta Grande KZ-59", -2493.3, -3358.2, "hideout" },
    { 0xffb3151d, "Marabunta Grande Type 9", -1351.7, 7123.8, "hideout" },
    { 0x017f9fed, "Martha's 1922", -3556.5, 8157.2, "found" },
    { 0x0dcc553c, "Mercenary LMG 6", 885.2, -194.9, "found" },
    { 0xe0fb4976, "Midlife Crisis VF5", -4400.0, 5560.0, "event" },
    { 0x9d587f85, "Mister Mangrove Laird 350", -3168.9, -5207.9, "mission", "Skunk Ape" },
    { 0x95ce7b6c, "Money Bag 1922", -2199.8, 7973.9, "found" },
    { 0x7334a196, "Moneymaker W-10", -1188.9, -1200.9, "shop", 1730, "classic" },
    { 0x95587c52, "Monty's 1922", 421.0, 1436.0, "mission", "The Missing Link" },
    { 0x0616263a, "Mossy Mediator", -6408.5, -6346.5, "shop", 1890, "classic" },
    { 0x4c727943, "Neon Sunset Type 9", -1369.1, -590.4, "shop", 2310, "classic" },
    { 0x619a96e0, "Nightmare KZ-59", -5977.0, 4551.0, "range" },
    { 0x64c5a615, "Nite Raptor K17", -2599.6, 1343.7, "shop", 2050, "premium" },
    { 0xfe7650ac, "Nitepower AZ1200", -2571.5, 1368.9, "shop", 4830, "premium" },
    { 0x2c65966e, "Pete's KZ-59", -763.0, 4377.0, "mission", "The Last Mile: Passing the Torch" },
    { 0x21c5830f, "Pocketblast DSG", -2331.0, 1246.0, "range" },
    { 0x97e22c2f, "PTT Youngin$ K17", -1684.9, -1976.3, "hideout" },
    { 0xf823d5f4, "Quarter Mile ES9", 121.0, 354.6, "hideout" },
    { 0x70c4d65d, "Raul's 1922", -336.0, 1672.0, "story" },
    { 0x2d4b3165, "Raul's CQB 556", 1335.0, -151.0, "mission", "Sunset" },
    { 0x8af6ecb7, "Raul's Heist 556", 1340.0, -152.0, "mission", "Sunset" },
    { 0xdbcadd80, "Redneck W-22", -3829.9, 7464.7, "found" },
    { 0xdd6a1fb3, "Ride Free H&L .38", -2020.7, 3921.2, "hideout" },
    { 0x20f85842, "Rogue Alpha DRX", -634.9, 222.7, "shop", 4410, "classic" },
    { 0x71500633, "Roxy's W-10", -844.8, -1534.0, "mission", "Photo/Shoot" },
    { 0xe60b1c1f, "Russo's 1922", 159.0, 5296.0, "found" },
    { 0x1eac0ce3, "San4San Gorse 425", -1333.6, 703.9, "hideout" },
    { 0xc8db537a, "San4San K17", -401.2, 1904.2, "hideout" },
    { 0xe4e24e72, "San4San KZ-59", -1263.0, 1207.6, "hideout" },
    { 0x026f10c5, "Sand Storm ES9", -2340.8, -3392.9, "shop", 1470, "classic" },
    { 0xe2e00556, "Scrapper VF5C", -6854.8, 3985.6, "hideout" },
    { 0x6980d289, "Shack Attack W-14", -5566.1, -1457.9, "shop", 2940, "classic" },
    { 0x8d73e454, "Shark Knife", -3264.4, 9141.5, "found" },
    { 0xf1652289, "Smuggler Gorse 425", -6118.4, -5882.4, "found" },
    { 0x6e8770ba, "Soldier's Combat Knife", -6643.0, -1699.4, "found" },
    { 0x0a9f3c6b, "Spangled Vatra", -1727.4, 435.7, "shop", 2520, "classic" },
    { 0x5f754aa1, "Star Spangled 556", -1787.1, -2456.4, "shop", 3050, "premium" },
    { 0x0eb9aede, "Stoner K17 MCD", -2805.1, 4512.0, "found" },
    { 0x4b9fc780, "Swamp Bait Akulus", -3570.0, -4089.6, "found" },
    { 0x83c4ecc5, "Tallaloko Knife", -1879.2, 7025.6, "found" },
    { 0xab657cd9, "The Guardian ES18", -1431.8, 179.7, "hideout" },
    { 0xfa45f3cf, "The Patriarch DRX", -2947.7, 6606.8, "found" },
    { 0x0094be96, "The Silver 1922", -2330.9, -3404.0, "shop", 2210, "classic" },
    { 0x92ac39dc, "Throttler Verro", -1185.8, 3752.2, "hideout" },
    { 0xe467d276, "Turnt Nipper .38", -7332.2, -711.7, "found" },
    { 0xb042ca80, "Twin's Laird 350", -2616.6, 6798.0, "found" },
    { 0x71ce2f14, "Tyrone's W-10", -819.0, 1431.0, "mission", "Collect Tyrone's Gift" },
    { 0xa634a68b, "Unpacked Comshot 12", -2847.9, -6246.1, "found" },
    { 0x1cdb2cbb, "Vice City Heathen", 1680.0, 1362.3, "shop", 5150, "premium" },
    { 0xfc3c459d, "Watcher Pro Moreland 850", -2041.0, 2857.3, "shop", 1470, "classic" },
    { 0xd93f5080, "Woodhatch Longshot", -6759.1, -88.1, "shop", 2990, "premium" },
    { 0x4b76ed28, "Zodiac Nipper .38", 1821.7, 603.2, "hideout" },
}

-- Kit id -> how to get it, shown on the open map. From tools/obtention.txt.
local OBTAIN = {
    [0xb1ac303b] = "Permit Keys, épave du bateau d'espionnage à la pointe sud-est. Ouvrir la petite trappe en bois.",
    [0x8be3aa44] = "Achat chez Zenon's Pawn Shop, La Perle : 2 780 $.",
    [0x65761b58] = "Obtenue automatiquement après Cooties (chapitre 3).",
    [0x9b775a81] = "Récompense automatique après Photo/Shoot (chapitre 4).",
    [0x6dbbea37] = "Achat chez Pawn & Gun, Port Gellhorn : 1 790 $.",
    [0x9d09b5d0] = "Entrepôt Black Eagle, Balsero, pièce verrouillée dans l'angle nord. Porte : 789987. Coffre : 031462. Les employés appellent la police.",
    [0xd6856f41] = "Entrepôt Black Eagle, Balsero, zone grillagée. Déplacer les palettes avec le chariot élévateur ; Lucia peut aussi se faufiler entre les cartons et le grillage.",
    [0x5a297b68] = "Easter egg President Russo : résoudre le puzzle de lavage de cerveau dans le deuxième bunker.",
    [0xda248785] = "Après la fin de l'histoire, retourner au garage de la Phoenix saisie (mission Unwanted Attention) : bureau de l'arrière-salle.",
    [0x4024a027] = "Achat chez Vice City Gun & Pawn, Rockridge : 5 930 $.",
    [0xdb02c2bc] = "Frogswater, minigolf abandonné Dino Golf. Cages de frappe au nord-est.",
    [0x818f19bc] = "Ultimate Edition : disponible à partir du chapitre 2, dans le casier d'armes.",
    [0x6267136c] = "Après Safe Word (chapitre 3), garage du manoir de Gil : près du râtelier de queues de billard.",
    [0x24708d4a] = "Port de Vice City, conteneur SCOOP au nord-est. Coupe-boulon (Cut-off Tool) nécessaire.",
    [0x38065d83] = "Le Perle Trap House, La Perle. Chambre sud-est.",
    [0x7ac01354] = "Industrial Weed Grow. Rez-de-chaussée, zone grillagée au sud du bâtiment.",
    [0x2f1c94e7] = "Brooks Boatworks, Port Gellhorn. Petit bureau à l'étage, côté est.",
    [0xd127a8df] = "Tequesta, garage derrière le Sunrise Motel. Pousser la pile de papier toilette.",
    [0x62dd0d81] = "Easter egg President Russo : deuxième bunker, garage où se trouve le char.",
    [0xf7d3f9b2] = "Balsero, caravane au sud-ouest du Griffin Shooting Range. Ouvrir la trappe au sol et explorer le bunker.",
    [0x51d3a2e9] = "Gellhorn, cabane à l'ouest de la route, face à Emerald River. Enfoncer la porte, descendre dans le tunnel et le suivre jusqu'au cadavre.",
    [0x5e50e4e2] = "Millport, chantier naval au nord-est. Grimper avec un véhicule jusqu'au conteneur SCOOP. Coupe-boulon nécessaire.",
    [0x56d31b70] = "Port Gellhorn, en face de la caravane de Dunk. Tirer sur les cordes du canapé suspendu à l'arbre, puis s'asseoir dessus.",
    [0xa9d4522f] = "Mission secrète By Invitation Only (se faire arrêter à Capri) : dans le SUV où vous reprenez votre équipement. Si oubliée : jardin de la maison, contre une chaise.",
    [0x9da186b7] = "Mission facultative Pelican Valley Outpost : hangar à bateaux, près du corps du scientifique. Coffre de la maison : 0072. Porte du hangar : 0212.",
    [0xd1f59b29] = "Gullet Marsh, cabane au milieu du marais : dehors, près des corps et de la fenêtre où quelqu'un est suspendu.",
    [0xb8c92e0f] = "Easter egg Ghost Ship : dans l'épave du bateau, sous l'eau.",
    [0x80cdcb78] = "Achat chez Gellhorn Outfitters, Port Gellhorn : 2 420 $.",
    [0x53371ed1] = "Achat chez Iron & Oak, Stockyard : 3 680 $.",
    [0xa8151ff9] = "East Lummox County, caravane à l'ouest du bar The Steel Drop, près de deux corps.",
    [0x11a1b24a] = "Bonanza, au sud de la route : ouvrir le coffre de la voiture bleue prise dans la coulée de boue.",
    [0xd6587a06] = "MANQUABLE. Mission Don Gone (chapitre 1) : dans le coffre de la voiture de Donnie, avant de la détruire.",
    [0x50f88a6e] = "Après Swamped (chapitre 1), retourner à l'abattoir de Big Pine : planté dans une table du bâtiment nord-ouest.",
    [0xc40f3ec4] = "À l'ouest de Bobcat Key, au fond de l'eau, juste sous le yacht entouré de corps.",
    [0xec0bdc6a] = "Riquezas Key, bord nord-est. Plonger près des débris flottants : sous l'épave du bateau.",
    [0x9e7557a0] = "Événement aléatoire Dumpster Lawyer, à Vice City. Après quelques rencontres, lui donner des narcotiques ou des bijoux transportés dans un sac de stockage.",
    [0x599a84fe] = "Ultimate Edition : disponible dès le début du jeu.",
    [0x520e3438] = "MANQUABLE. Mission Headliners (chapitre 4) : choisir de rester dans la boîte de nuit, puis fouiller l'arrière-salle du combat contre DWNPLY.",
    [0x4e1ccd51] = "Manifest Canyon, après la mission secondaire Twist Wrist, Smash, Grab. Au sud des rails, près de la moto accidentée et du corps d'EJ.",
    [0x0bfab262] = "Ultimate Edition. Illegal Goods Store, Southside : petit bureau à l'est du bâtiment.",
    [0x02679e44] = "Emerald Springs, grotte Selkie Hole. Prendre l'équipement de plongée et suivre la corde : planté au sol à gauche, au point le plus bas.",
    [0x73196453] = "Événement aléatoire Drug Deal Sniper, Washington Beach (le soir) : ensuite, sur le toit d'un immeuble voisin.",
    [0x79e5735b] = "Irons Building Supply, Ambrosia. Mur nord du rez-de-chaussée.",
    [0xe6e3a4e2] = "Hog Stars Garage, Ambrosia. Au centre du bâtiment, face au bar.",
    [0x0369e5c7] = "Achat chez Guns Aplenty!, Watson Bay : 2 000 $.",
    [0x1d0118bb] = "Achat chez Rusty Willis Jr. Hunting Supplies, mont Kalaga : 3 890 $.",
    [0x9c1bf672] = "MANQUABLE. Mission VCIA Takedown (chapitre 4) : avec Jason, vers la fin, au sol pendant la défense d'Andrea après la poursuite de la camionnette.",
    [0x879291fc] = "MANQUABLE. Mission secrète No Paws Clause : sauver le personnage, puis choisir l'arme en récompense.",
    [0x64572c77] = "MANQUABLE. Mission Safe Word (chapitre 3) : réussir l'exercice d'ouverture du coffre dans la salle de préparation. Encore possible jusqu'au début de The Cartel Heist.",
    [0x00e292b5] = "Leonida Carrier Warehouse, Balsero. Salle centrale du bâtiment principal.",
    [0xe2d331af] = "Casa Guardia, Little Cuba. Armurerie au sud-ouest du rez-de-chaussée.",
    [0x6856d78e] = "Saber Shipping Facility, Balsero. À l'étage, près du bureau contenant le coffre.",
    [0x9ba43839] = "Événement aléatoire Gun Nut, Key Lento. Venir seul ; si la radio s'entend, enfoncer la porte et abattre l'homme armé : mallette sur le comptoir de la cuisine.",
    [0xa0bb0fa6] = "Kingpin Bowling, Port Gellhorn. Sur une table de billard au nord-est du bâtiment.",
    [0xec552a26] = "Easter egg Circles of Hell : contre le trône en bois, après avoir terminé le défi.",
    [0x1fff4d15] = "Achat chez Phil's Ammu-Nation, Southside : 3 780 $.",
    [0x0d6f81ae] = "Mill Station Radar Base, Grassrivers. Grande pièce au sud du bâtiment.",
    [0x50b817d4] = "Événement aléatoire : conduire deux chasseurs à l'hôpital. Récompense à la fin. Plusieurs lieux possibles.",
    [0xf80bfc1e] = "Événement aléatoire Drug Deal Sniper, Washington Beach (le soir) : ensuite, sur le toit d'un immeuble voisin.",
    [0xe96513dc] = "Événement aléatoire Drug Deal Sniper, Washington Beach (le soir) : ensuite, sur le toit d'un immeuble voisin.",
    [0x3761eb13] = "Achat chez Iron & Oak, Stockyard : 1 260 $.",
    [0x811509a3] = "MANQUABLE. Easter egg Hyde Island Kidnapping : éliminer le chasseur qui vous traque, puis prendre l'arme sur son corps.",
    [0xe7a27cdf] = "Achat chez Biff's Gun Supply, Ambrosia : 2 260 $.",
    [0xf2abae5d] = "Mission secondaire Veteran Hunted : récompense après la première chasse avec Bret.",
    [0xcfe4614a] = "Sunrise RV Park, Grassrivers. Dans le camping-car au centre de la boucle sud.",
    [0x639ca278] = "Manatee Motel, Grassrivers. Chambre ouest.",
    [0x0cb1ac53] = "Fishing Shacks, Grassrivers. Dans le bâtiment central.",
    [0x4cd636ac] = "Vespucci Mansion, Rialto Islands. Deuxième niveau, dans la chambre des coffres.",
    [0x60daf863] = "Stash House, Port Gellhorn. Dans la cuisine de la maison.",
    [0x2734929a] = "June Warehouse, Port Gellhorn. Garage, contre le mur sud.",
    [0xc487db86] = "Palmer Fishing Warehouse, Watson Bay. Étage du bâtiment central, près du coffre.",
    [0x9f65abb0] = "Watson Bay Safehouse. À l'étage de la maison, près de la cuisine.",
    [0xdae3171d] = "Achat chez Martez Empeños, Little Cuba : 3 570 $.",
    [0x555e2464] = "MANQUABLE. Ocean Beach, immeuble Bobby Hurricane's, entre 12 h et 13 h. Monter essayer la porte de l'appartement, redescendre par la ruelle, puis revenir : l'arme est au sol près des corps.",
    [0xf71dd6de] = "Lucia uniquement. Little Cuba, dans une bouche d'aération sur le toit à l'ouest de Payday Loans, là où elle la cache pendant le prologue.",
    [0xb45b016e] = "Bonanza, garage sur la colline (porte latérale) : dans le coffre du véhicule Martha's Vamos.",
    [0x3a6bbcfc] = "Achat chez Chuck's Tackle & Shot, Key Lento : 1 160 $.",
    [0xd7979f08] = "MANQUABLE. Événement aléatoire à Hamlet : deux membres M7 retiennent un commerçant dans un entrepôt. Prendre l'arme avant de partir.",
    [0x6ff3db61] = "Nova Auto Junkyard, Hamlet. Sous l'abri au nord de la casse.",
    [0xffb3151d] = "Weed Grow M7, East Lummox County. Grand bâtiment au sud, bureau arrière.",
    [0x017f9fed] = "Moreau, maison en ruine de l'Outlaw Shack. Entrer par l'escalier est puis l'échelle, et fouiller la cheminée.",
    [0x0dcc553c] = "Port de Vice City, conteneur SCOOP au nord-est. Coupe-boulon nécessaire. Zone gardée : arriver par l'eau.",
    [0xe0fb4976] = "Événement aléatoire à l'aérodrome au nord-ouest de North Kelly County, entre 1 h et 5 h : dans la camionnette des bikers. Ne pas la faire exploser.",
    [0x9d587f85] = "Mission secondaire Help Kirk Find Mr. Mangrove : obtenue automatiquement pendant la chasse avec Kirk.",
    [0x95ce7b6c] = "East Lummox County, caravane à l'ouest du bar The Steel Drop, sur le canapé.",
    [0x7334a196] = "Achat chez Tequesta Guns & Ammo, Tequesta : 1 730 $.",
    [0x95587c52] = "MANQUABLE. Mission The Missing Link (chapitre 3) : dans la pièce où Monty est neutralisé. Si vous l'avez descendu dans la piscine, vérifier ensuite le bord de la piscine (alligator).",
    [0x0616263a] = "Achat chez Barrage Gun Supply, Southwind : 1 890 $.",
    [0x4c727943] = "Achat chez Vice City Firearms, Salton : 2 310 $.",
    [0x619a96e0] = "Rodgers Ranch & Shooting Range, Port Gellhorn : 2 630 $, après l'or dans tous les défis du stand.",
    [0x64c5a615] = "Achat chez Black Eagle, Balsero : 2 050 $.",
    [0xfe7650ac] = "Achat chez Black Eagle, Balsero : 4 830 $.",
    [0x2c65966e] = "MANQUABLE. Première mission de Pilot Pete, The Last Mile: Passing the Torch : au fond du hangar de l'avion.",
    [0x21c5830f] = "Griffin Shooting Range, Balsero : 2 840 $, après l'or dans tous les défis du stand.",
    [0x97e22c2f] = "Kamar Devon Community Center, Southside. Dans la cuisine.",
    [0xf823d5f4] = "Chatfield Storage & Logistics, Waxman Island. Dans le bureau.",
    [0x70c4d65d] = "Après Operation Savage Glory (chapitre 5), retourner à la salle de préparation de Stockyard : à l'étage, avec les lunettes de Raul.",
    [0x2d4b3165] = "Obtenue automatiquement pendant Sunset (chapitre 4).",
    [0x8af6ecb7] = "Obtenue automatiquement pendant Sunset (chapitre 4).",
    [0xdbcadd80] = "Moreau, wagon jaune près des cibles de tir, au sud-ouest de Top Fun Drones.",
    [0xdd6a1fb3] = "Biker Hideout, Belville. Pièce nord du bar.",
    [0x20f85842] = "Achat chez Quickscope, Downtown : 4 410 $.",
    [0x71500633] = "Récompense automatique après Photo/Shoot (chapitre 4).",
    [0xe60b1c1f] = "Easter egg President Russo : dans le coffre du premier bunker. Entrée : 010317. Coffre : 2975.",
    [0x1eac0ce3] = "Parlor Apartments, Rockridge. Cuisine de l'appartement central.",
    [0xc8db537a] = "Sound4Sound Studio, La Perle. Petite réserve au sud-ouest.",
    [0xe4e24e72] = "JanJak's Garage, La Perle. Coin nord-est de la pièce.",
    [0x026f10c5] = "Achat chez Big Shots, Hamlet : 1 470 $.",
    [0xe2e00556] = "La Cascara Motel, Port Gellhorn. Dernier étage du bâtiment en ruine.",
    [0x6980d289] = "Achat chez Richardson Hunting Supplies, Grassrivers : 2 940 $.",
    [0x8d73e454] = "Ravin sous-marin à l'ouest de Hyde Island : au fond, près d'une cage à requin.",
    [0xf1652289] = "Permit Keys, île nord-ouest : près d'une petite épave sur la plage.",
    [0x6e8770ba] = "Bobcat Key, épave d'un char sur la côte ouest. Ouvrir la trappe supérieure.",
    [0x0a9f3c6b] = "Achat chez Jackson Firearms, Balsero : 2 520 $.",
    [0x5f754aa1] = "Achat chez Phil's Ammu-Nation, Southside : 3 050 $.",
    [0x0eb9aede] = "Big Day Motel, Ambrosia, chambre 115 : table de chevet à droite du lit. Code du coffre de la chambre : 4242.",
    [0x4b9fc780] = "Gullet Marsh, petite cabane au milieu du marais : à l'intérieur, au sol près des corps.",
    [0x83c4ecc5] = "Easter egg Lake Tallaloko Locked Cabin : au centre du cercle rituel dans la cabane.",
    [0xab657cd9] = "Saber Shipping Yard, Little Cuba. Bâtiment nord-ouest, près de l'échelle du toit.",
    [0xfa45f3cf] = "Réservoir Kalaga, coin sud-ouest. Suivre les bagages jusqu'à l'eau : sous l'eau, près de la voiture immergée.",
    [0x0094be96] = "Achat chez Big Shots, Hamlet : 2 210 $.",
    [0x92ac39dc] = "Farm Fix Meth Lab, Belville. Passerelle supérieure du grand entrepôt.",
    [0xe467d276] = "Bobcat Keys, pointe nord-ouest : planeur accroché à un arbre. Tirer sur le planeur ou ses cordes pour faire tomber l'arme.",
    [0xb042ca80] = "Parc du mont Kalaga, à l'est du réservoir. Au sol près d'un poste de chasse et d'un chasseur mort.",
    [0x71ce2f14] = "Après Spin on This, retourner voir Tyrone dans son appartement et prendre son cadeau.",
    [0xa634a68b] = "Key Lento, maison au nord-ouest du mini-marché. Entrer à l'étage : salle de bain de la chambre sud-est, derrière la porte.",
    [0x1cdb2cbb] = "Achat chez Prestige Firearms, Ocean Beach : 5 150 $.",
    [0xfc3c459d] = "Achat chez Tactical Outlet Guns, Belville : 1 470 $.",
    [0xd93f5080] = "Achat chez Woodhatch, Capri : 2 990 $.",
    [0x4b76ed28] = "Ocean Beach Lab, pièce est au fond du bâtiment, sur une table.",
}

local CHECK_S = 3 -- time between two looks at the inventories
local PER_TICK = 8 -- weapons checked, and blips made, in one tick
local NEAR = 15 -- weapons in the GPS list
local REORDER_M = 100 -- distance walked before the GPS list is sorted again
local INVENTORIES = { 0xC0000002 - 0x100000000, 0xC0000003 - 0x100000000 } -- Lucia, Jason, as i32

local HOW = {
    shop = "boutique",
    found = "à ramasser",
    hideout = "repaire de gang",
    mission = "mission",
    story = "après l'histoire",
    event = "événement",
    range = "stand de tir",
    lucia = "Lucia seulement",
    edition = "édition Ultimate",
}
local ICONS = { "unique", "classic", "premium", "hunting", "pawn", "taken" } -- in the unique_weapons folder
local SAFEHOUSE = 0xFA79D23F -- the game's blip style ours are based on

local function log(text)
    vise.log("unique_weapons: " .. text)
end

-- Kit id (hex) -> true when collected, false when the player took the mark off.
local taken = vise.storage.get("taken")
if type(taken) ~= "table" then
    taken = {}
end
local shown = vise.storage.get("show") ~= false
local show_taken = vise.storage.get("show_taken") ~= false

local blips = {} -- weapon index -> blip id
local near = {} -- weapon index on each GPS row
local styles = {} -- icon -> blip style
local step = 1 -- the next icon to make
local icon_wait = 0 -- seconds spent waiting for VISE's icon support
local readable = {} -- the inventories the game has right now
local sorted_x, sorted_y = nil, nil
local relist = true
local warned = false
local unsaved = false
local full = false -- the game made no blip: wait for the next pass

local function key(i)
    return string.format("%08x", WEAPONS[i][1])
end

local function call(native, signature, ...)
    local ok, a, b, c = pcall(vise.native.call, native, signature, ...)
    if ok then
        return a, b, c
    end
    return nil
end

local bridge = MenuBridge.new()
local gps_page = bridge:add_menu("unique_weapons", "Armes uniques", "Pistolet jaune : à trouver. Sur fond violet, jaune, vert ou bleu : en vente en armurerie classique, premium, de chasse ou chez un prêteur sur gages. Coche : récupérée.")
local taken_page = bridge:add_menu("unique_weapons_taken", "Armes uniques : récupérées", "Les armes déjà obtenues dans le jeu sont cochées toutes seules.")

local function hide(i)
    if blips[i] then
        GameUI.remove_blip(blips[i])
        blips[i] = nil
    end
end

local function mark(i, on)
    taken[key(i)] = on
    unsaved = true
    taken_page:set_toggle(key(i), on)
    hide(i) -- the next pass puts it back with its new icon
    relist = true
end

gps_page:add_toggle("show", "Afficher sur la carte", "", shown, function(on)
    shown = on
    vise.storage.set("show", on)
    if not on then
        for i = 1, #WEAPONS do
            hide(i)
        end
    end
end)
gps_page:add_toggle("show_taken", "Afficher les armes récupérées", "", show_taken, function(on)
    show_taken = on
    vise.storage.set("show_taken", on)
    for i = 1, #WEAPONS do
        if taken[key(i)] and not on then
            hide(i)
        end
    end
end)
for row = 1, NEAR do
    gps_page:add_action("near" .. row, "…", "GPS", function()
        local w = WEAPONS[near[row] or 0]
        if not w then
            return
        end
        local ok, why = GameUI.map.destination.set_coords({ x = w[3], y = w[4], z = 0 })
        if ok then
            GameUI.hint("Armes uniques", "GPS : " .. w[2], 5)
        else
            log("no GPS: " .. tostring(why))
        end
    end)
end
for i = 1, #WEAPONS do
    -- A weapon with no place on the map has its details here instead.
    local how = if WEAPONS[i][3] then "" else OBTAIN[WEAPONS[i][1]]
    taken_page:add_toggle(key(i), WEAPONS[i][2], how, taken[key(i)] == true, function(on)
        mark(i, on)
    end)
end
if not bridge:sync(true) then
    log("menu not published")
end

-- The mark the game itself keeps for each variant once it was collected, even if it was sold or lost
-- since. Read only; a statistic is asked for by three hashes: what, which one, whose.
local stat_id, stat_value = buffer.create(64), buffer.create(64)
buffer.writeu32(stat_id, 0, vise.joaat("kitcollected"))
buffer.writeu32(stat_id, 8, vise.joaat("story000"))

local function collected(i)
    buffer.writeu32(stat_id, 4, WEAPONS[i][1])
    buffer.fill(stat_value, 0, 0)
    if call("STATS::STAT_ID_GET_INT", "buf,buf->b", stat_id, stat_value) then
        return buffer.readi32(stat_value, 0) > 0
    end
    buffer.fill(stat_value, 0, 0)
    return call("STATS::STAT_ID_GET_BOOL", "buf,buf->b", stat_id, stat_value) == true and buffer.readu8(stat_value, 0) > 0
end

-- Marks a weapon that was collected or that one of the two characters owns, unless the player already decided.
local function check_owned(i)
    if taken[key(i)] ~= nil then
        return
    end
    if #readable > 0 and collected(i) then -- an inventory to read: a save is loaded
        mark(i, true)
        log("collected: " .. WEAPONS[i][2])
        return
    end
    for _, inventory in ipairs(readable) do
        local count = call("INVENTORY::_INVENTORY_GET_ITEM_QUANTITY_WITH_ITEMID", "i32,u32,b->i32", inventory, WEAPONS[i][1], false)
        if count and count > 0 then
            mark(i, true)
            log("owned: " .. WEAPONS[i][2])
            return
        end
    end
end

-- Loading a save can drop the blips: forget those the game no longer has.
local function check_blip(i)
    local id = blips[i]
    if not id then
        return
    end
    local x, y = call("MAP::GET_BLIP_COORDS", "i32->v3", id)
    if x == 0 and y == 0 and call("MAP::DOES_BLIP_EXIST", "i32->b", id) == false then
        blips[i] = nil
    end
end

-- Makes one icon per tick, as each takes a few ms. True once all are made. What this VISE cannot do
-- is left out: the blips then keep the game's look.
-- No GameUI.map.row here: with six filter rows the game crashed as its map opened (VISE 1.2.1).
local function make_styles(dt)
    if step > #ICONS then
        return true
    end
    local can = GameUI.capabilities
    if not (can.map_styles and can.map_sprites) then
        icon_wait += dt
        if icon_wait > 15 then
            step = #ICONS + 1
            log("no icons: this VISE cannot make them")
        end
        return false
    end
    local icon = ICONS[step]
    local sprite, problem = GameUI.map.sprite(icon, { image = "unique_weapons/" .. icon .. ".png", frame = "none" })
    if sprite then
        styles[icon], problem = GameUI.map.style(icon, { parent = SAFEHOUSE, sprite = sprite })
    end
    if not styles[icon] then
        log("no icon " .. icon .. ": " .. tostring(problem))
    end
    step += 1
    return false
end

local function icon_of(i)
    return if taken[key(i)] then "taken" else WEAPONS[i][7] or "unique"
end

-- Puts a weapon on the map. False when the game made no blip.
local function show(i)
    local w = WEAPONS[i]
    local style = styles[icon_of(i)]
    -- Without an icon: the game's yellow.
    local options = if style then { style = style } else { color = 0x96085F9C }
    if GameUI.capabilities.text_keys then
        options.text = w[2]
    end
    -- The map is flat: the height is not in the data and not needed.
    local id, why = GameUI.map.blip({ x = w[3], y = w[4], z = 0 }, options)
    if not id then
        if not warned then
            warned = true
            log("no blip: " .. tostring(why))
        end
        return false
    end
    blips[i] = id
    return true
end

local function list_nearest(x, y)
    local found = {}
    for i, w in ipairs(WEAPONS) do
        if w[3] and not taken[key(i)] then
            table.insert(found, { i = i, m = math.sqrt((w[3] - x) ^ 2 + (w[4] - y) ^ 2) })
        end
    end
    table.sort(found, function(a, b)
        return a.m < b.m
    end)
    for row = 1, NEAR do
        local f = found[row]
        near[row] = f and f.i
        local text = "—"
        if f then
            local w = WEAPONS[f.i]
            local extra = if w[5] == "shop" then " " .. w[6] .. " $" elseif w[6] then " " .. w[6] else ""
            text = string.format("%s (%.0f m) %s%s", w[2], f.m, HOW[w[5]], extra)
        end
        gps_page:set_label("near" .. row, text)
    end
    sorted_x, sorted_y = x, y
    relist = false
end

-- The card of the weapon under the map's cursor ----------------------------------------------
-- The game holds every script while its map is open, so this runs in the drawing callback, without
-- natives. VISE does not tell what the cursor is on: the game's own "selected marker" is read from
-- memory, never written. Addresses: LeonidaCollectibles (GPL-3.0), game build 1.0.2.1.
local MAP_MANAGER, MAP_OPEN = 0x74FC260, 0x40D
local MARKERS, SELECTED = 0x999ABD0, 0x650
local BUILD_CHECKS = { -- code of that build; anywhere else there are no cards
    { 0x22DA8C0, "\x56\x48\x83\xEC\x30\x48\x89\xCE" },
    { 0xC1A840, "\x48\x8B\x05\x89\x03\xD8\x08\xC3" },
}
-- shortcut: memory is only cleared on the tick, which waits while the map is open. Reading on every
-- 6th frame leaves room for hours; read less often if the log ever says "not enough memory".
local READ_EVERY = 6

local base = nil -- nil: not known yet, false: another build
local frames = 0
local map_open = false
local card = nil -- what is drawn now: weapon, screen height, lines

local function find_game()
    local at = tonumber(call("VISE::_GAME_IMAGE_BASE", "->u64"))
    if not at or at == 0 then
        return
    end
    base = at
    for _, check in ipairs(BUILD_CHECKS) do
        local code = vise.memory.read(at + check[1], 8)
        if not code or buffer.readstring(code, 0, 8) ~= check[2] then
            base = false
            log("other game build: no details under the map's cursor")
            return
        end
    end
    log("details under the map's cursor: ready")
end

local function pointer(at)
    local b = vise.memory.read(at, 8)
    local p = if b then buffer.readu32(b, 0) + buffer.readu32(b, 4) * 0x100000000 else 0
    return if p >= 0x10000 and p < 0x800000000000 then p else nil
end

-- The weapon the open map's cursor is on, or nil.
local function under_cursor()
    local map = pointer(base + MAP_MANAGER)
    local open = map and vise.memory.read(map + MAP_OPEN, 1)
    map_open = open ~= nil and buffer.readu8(open, 0) == 1
    if not map_open then
        return nil
    end
    local markers = pointer(base + MARKERS)
    local b = markers and vise.memory.read(markers + SELECTED, 4)
    local selected = if b then buffer.readu32(b, 0) else 0
    if selected ~= 0 then
        for i, id in pairs(blips) do
            if id % 0x100000000 == selected then
                return i
            end
        end
    end
    return nil
end

local function wrap(text, size, width)
    local lines, line = {}, ""
    for word in string.gmatch(text, "%S+") do
        local longer = if line == "" then word else line .. " " .. word
        local w = vise.ui.measure_text_px(longer, size, 0)
        if w == 0 then
            w = #longer * size * 0.5 -- not measured: a guess
        end
        if w > width and line ~= "" then
            table.insert(lines, line)
            line = word
        else
            line = longer
        end
    end
    table.insert(lines, line)
    return lines
end

local function draw_card()
    frames += 1
    if not base then
        return
    end
    local ui = vise.ui
    local w, h = ui.viewport_size()
    if h < 100 then
        return
    end
    local k = h / 1080
    if frames % READ_EVERY == 0 then
        local i = under_cursor()
        if not i then
            card = nil
        elseif not card or card.i ~= i or card.h ~= h then
            local weapon = WEAPONS[i]
            card = {
                i = i,
                h = h,
                got = taken[key(i)] == true,
                missable = string.find(OBTAIN[weapon[1]], "MANQUABLE", 1, true) == 1,
                lines = wrap(OBTAIN[weapon[1]], 19 * k, 600 * k),
            }
        end
    end
    if map_open then
        -- A pixel nobody can see. VISE's external overlay is a window that hides when nothing is
        -- drawn: showing it again for each card made the game freeze for a moment.
        ui.draw_rect(0, 0, 1, 1, 0, 0, 0, 0.004)
    end
    if not card then
        return
    end
    -- Bottom centre, above the game's button hints.
    local high = (62 + 26 * #card.lines) * k
    local x, y = w / 2 - 320 * k, h - 110 * k - high
    ui.draw_rect(x, y, 640 * k, high, 0.07, 0.08, 0.11, 0.94, 10 * k)
    ui.draw_text_px(x + 20 * k, y + 12 * k, WEAPONS[card.i][2], 25 * k, 1, 0.8, 0.24, 1, 2, 0)
    if card.got then
        ui.draw_text_px(x + 620 * k, y + 16 * k, "RÉCUPÉRÉE", 18 * k, 0.35, 0.9, 0.5, 1, 1, 2)
    elseif card.missable then
        ui.draw_text_px(x + 620 * k, y + 16 * k, "MANQUABLE", 18 * k, 1, 0.45, 0.4, 1, 1, 2)
    end
    for n, line in ipairs(card.lines) do
        ui.draw_text_px(x + 20 * k, y + (22 + 26 * n) * k, line, 19 * k, 1, 1, 1, 1, 0, 0)
    end
end

local cards = vise.memory and vise.ui and vise.ui.draw_text_px and vise.ui.measure_text_px
if cards then
    vise.ui.on_hud(function()
        if not cards then
            return
        end
        local ok, why = pcall(draw_card)
        if not ok then
            cards = false
            log("details under the map's cursor stopped: " .. tostring(why))
        end
    end)
else
    log("this VISE cannot show details under the map's cursor")
end

local cursor = #WEAPONS + 1 -- past the end: waiting for the next pass
local waited, menu_waited = CHECK_S, 0

vise.on_tick(function(dt)
    bridge:poll()
    waited += dt
    menu_waited += dt
    if menu_waited >= 0.25 and bridge:is_dirty() then
        menu_waited = 0
        bridge:sync(false)
    end
    if not vise.native.available() then
        return
    end
    GameUI.update()
    if cards and base == nil then
        find_game()
    end

    local ped = call("PLAYER::PLAYER_PED_ID", "->h")
    if not ped or not vise.native.handle_valid(ped) then
        return
    end
    local styled = make_styles(dt)
    if cursor > #WEAPONS and waited >= CHECK_S then
        waited = 0
        cursor = 1
        full = false
        readable = {}
        for _, inventory in ipairs(INVENTORIES) do
            if call("INVENTORY::_INVENTORY_GET_INVENTORY_IS_VALID", "i32->b", inventory) then
                table.insert(readable, inventory)
            end
        end
        local x, y = call("ENTITY::GET_ENTITY_COORDS", "h,b->v3", ped, true)
        if x and (relist or math.abs(x - sorted_x) + math.abs(y - sorted_y) > REORDER_M) then
            list_nearest(x, y)
        end
    end
    for _ = 1, PER_TICK do
        if cursor > #WEAPONS then
            if unsaved then
                unsaved = false
                if not vise.storage.set("taken", taken) then
                    log("marks not saved")
                end
            end
            return
        end
        local i = cursor
        cursor += 1
        check_owned(i)
        check_blip(i)
        local wanted = shown and WEAPONS[i][3] and (show_taken or not taken[key(i)])
        if wanted and styled and not full and not blips[i] then
            full = not show(i)
        end
    end
end)

vise.on_unload(function()
    GameUI.close_all()
end)
