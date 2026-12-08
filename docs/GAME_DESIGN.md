# Document de conception — Mystic Island

Ce document rassemble les décisions validées pour guider le développement. Les éléments marqués « prévu » ne sont pas encore présents dans le prototype.

## Vision
Jeu d'aventure et d'exploration 3D fantasy avec une direction artistique anime originale. Développement sous Godot 4, PC en priorité, avec une architecture qui pourra évoluer vers le mobile. Le projet doit rester gratuit à développer autant que possible.

## Monde
- Cinq grandes îles reliées par des portails.
- Première zone : **Royaume d'Émeraude**.
- Ville principale : **Valdor**, ville libre sans roi ni reine.
- Château ouvert à tous : salle du trône, salle des trésors, salle des cartes et salle des maîtres.
- Chaque île doit avoir ses paysages, villages ou villes, monstres, quêtes, secrets, donjons, trésors et boss.
- Déplacements prévus : à pied, montures terrestres, bateaux, montures volantes et portails. Pas d'exploration sous-marine ni de construction par les joueurs.

## Personnage et progression
- Personnage à la troisième personne, entièrement personnalisable.
- Races prévues : humain, elfe, nain, démon et ange.
- Pas de classe fixe : combiner armes et magie.
- Niveaux, expérience et points de compétence.
- Caractéristiques envisagées : vitalité, force, défense, intelligence et agilité.

## Combat et créatures
- Combat stratégique : armes, magie, esquive, cartes et compétences.
- Boss difficiles avec plusieurs phases.
- Créatures prévues : slimes, loups, gobelins, trolls, golems, dragons et créatures rares ou secrètes.
- Les cartes de monstres sont obtenues en récompense après les combats ou captures prévues, puis enregistrées au comptoir dédié.

## Cartes et inventaire
Objectif : 100 cartes au total.
- 30 sorts
- 20 armes
- 25 objets, dont objets de quête
- 20 potions
- 5 cartes de monstres légendaires (une par île)

Raretés : Commun, Peu commun, Épique, Mythique, Secret, Unique et Légendaire.
- Doublons autorisés, pas de fusion.
- Sorts réutilisables ; potions et objets consommables consommés à l'utilisation ; armes conservées jusqu'à leur casse.
- Cartes échangeables ou vendables selon leur catégorie.
- Inventaire de 40 emplacements, sans limite par catégorie.
- Si l'inventaire est plein, il faut libérer une place avant de ramasser un nouvel objet.
- Les cartes de monstres ne seront pas vendues dans la boutique générale : elles ont un comptoir séparé.

## Ville, commerces et activités
Commerces prévus à Valdor : armurerie, potions, objets, cartes générales, décorations et auberge. Ajouter un comptoir dédié aux cartes de monstres.
- Tableau de chasse avec objectifs précis par espèce et récompenses en or, expérience, objets, potions ou cartes.
- Maisons, marché, fontaine, bancs, lampadaires et éléments décoratifs.
- **Tournois de Chifourmi** : tournoi quotidien prévu à Valdor, 20 participants, élimination automatique, classement et récompenses. Le prototype pourra d'abord simuler les participants avec des personnages non-joueurs.

## Multijoueur — prévu, non implémenté
- Modes envisagés : solo, coopération et joueur contre joueur.
- Objectif de conception : jusqu'à 100 joueurs par serveur, équipes de 10.
- Tournois dédiés de 20 participants, communication et événements hebdomadaires.
- Ces objectifs nécessiteront une architecture réseau et des tests spécifiques ; ils ne sont pas inclus dans le prototype actuel.

## Étapes de développement
1. Base Godot : projet, scène principale, contrôles et caméra.
2. Prototype du Royaume d'Émeraude : terrain, chemins, végétation, Valdor et château.
3. Boucle de jeu : interactions, combat simple, première créature et première quête.
4. Progression : inventaire, cartes, équipement et récompenses.
5. Contenu : commerces, donjons, boss, secrets et tournoi local simulé.
6. Extension : autres îles, sauvegarde et optimisation.
7. Étude du multijoueur après stabilisation du mode solo.

## État actuel
La première base contient le projet Godot, une scène de monde générée par script et un personnage capsule de test contrôlable. Les formes géométriques sont temporaires. Aucun système de combat, inventaire, quête, sauvegarde, contenu final ou multijoueur n'est encore implémenté. Le projet doit être ouvert et testé dans Godot 4 avant de considérer cette base comme validée.
