# Personas — App Itinérance

**Statut :** provisoire, à valider auprès des personnes concernées
**Base factuelle :** deux rencontres directes, une troisième partielle, et les propositions d'un intervenant
**Dernière mise à jour :** 13 août 2026

---

## Comment lire ce document

Ces personas ne sont pas des inventions destinées à rendre le projet sympathique. Chacune est **ancrée dans des rencontres réelles**, et chacune indique en tête sur combien de personnes elle repose. Quand c'est une personne, c'est écrit.

Elles servent à trancher des décisions de produit. Chaque persona se termine donc par ce qu'elle **impose** concrètement, et par ce qu'on **ignore encore** à son sujet.

**Trois règles pour les faire vivre :**

1. **Ne rien ajouter qui ne vienne d'une source.** Une persona enrichie à l'imagination devient une fiction que l'équipe finit par traiter comme une donnée. S'il faut supposer, écrire « hypothèse ».
2. **Pas de prénom inventé.** Un prénom invite à broder, et avec si peu de rencontres il risquerait de ressembler à quelqu'un de réel. Les personas sont désignées par ce qu'elles vivent.
3. **Rien d'identifiant.** Ni nom, ni lieu fréquenté, ni parcours de vie reconnaissable. Les notes brutes ne doivent pas entrer dans ce dépôt.

Le §4 — qui nous n'avons pas rencontré — compte autant que les trois autres.

---

## 1. La personne installée dans la ville

> *Fondée sur une rencontre directe, recoupée en partie par une seconde.*

### Sa situation

Elle vit dans la rue depuis un certain temps et connaît le terrain : les endroits où l'on peut dormir, les services, les horaires, ce qui se fait et ce qui ne se fait pas. **Son réseau d'information est humain** — le bouche-à-oreille est plus rapide et plus fiable que n'importe quel site web.

Elle se fait un revenu par ses propres moyens, comme la collecte de canettes. Ce n'est pas de la mendicité : c'est un travail, avec sa logistique — trouver des sacs, transporter, écouler.

**Elle veut un emploi.** Elle a de l'expérience professionnelle et sait ce qu'elle cherche. Ce qui bloque est matériel : pas d'adresse, pas de téléphone où être rappelée, pas de moyen de se présenter propre.

Elle se fait voler régulièrement. Téléphone, médicaments. C'est la première chose dont elle parle.

### Sa journée

Elle tourne autour de contraintes horaires qui ne s'accordent pas entre elles. Un service impose la douche à l'arrivée ; un autre ne l'impose pas mais n'accueille que quelques heures avant de remettre dehors. Un repas est servi à telle heure, à l'autre bout de la ville. Chaque déplacement coûte du temps et de l'énergie, et un déplacement pour rien se paie.

### Ce qu'elle nous impose

- **Les conditions d'accès avant tout le reste.** Ce n'est ni l'adresse ni l'horaire qui décident où elle va, c'est ce qu'on exigera d'elle à l'entrée et combien de temps elle pourra rester.
- **Ne jamais la faire se déplacer pour rien.** Une information périmée présentée comme fraîche lui coûte plus qu'une information absente.
- **Ne pas se contenter de « trouver des ressources ».** Garder ses affaires (#12), refaire ses papiers (#13), trouver du travail (#14) comptent autant que manger et dormir.
- **Ne pas supposer qu'elle a un téléphone.** Le sien a été volé.

### Ce qu'on ignore

Comment elle s'informe réellement au quotidien. Ce qu'elle ferait d'une application, si elle en voulait une. Depuis combien de temps elle est dans cette situation, et si ça change ses besoins.

---

## 2. La personne qui vient d'arriver

> *Fondée sur une rencontre directe.*

### Sa situation

Elle est arrivée d'une autre ville il y a quelques semaines. **Elle a été dépouillée dès son arrivée** — papiers, cartes, téléphone. Sans papiers, presque tout se bloque : pas d'embauche, pas de bail, pas de prestation. Et les refaire demande des papiers, une adresse, parfois de l'argent.

Elle a un métier, qualifié, et ses cartes de compétence ont disparu avec le reste. Elle a un projet précis : travailler dans tel secteur, se loger dans tel quartier. Ce n'est pas quelqu'un qui subit — c'est quelqu'un qui a un plan et à qui il manque les moyens de l'exécuter.

Elle vit avec un animal, auquel elle tient absolument.

Ce n'est pas son premier épisode de rue.

### Ce qui la distingue de la première

**Elle n'a pas de réseau.** C'est la différence décisive. La première sait où aller parce qu'on le lui a dit ; celle-ci ne connaît personne, ne sait pas ce qui existe, et découvre la ville au pire moment.

C'est **la meilleure raison d'être de l'application**. Pour quelqu'un d'installé, le réseau humain bat n'importe quel outil. Pour quelqu'un qui arrive, il n'y a rien à battre.

### Ce qu'elle nous impose

- **Une entrée par le besoin, jamais par le nom du service.** Elle ne connaît ni les sigles, ni les organismes, ni ce qu'ils font. « Manger », « dormir », « papiers » — pas une liste d'acronymes.
- **L'animal est une condition d'accès de premier plan** (#15). Elle ne renoncera pas à son animal ; elle renoncera à l'hébergement. L'information doit être visible avant qu'elle se déplace.
- **Les papiers d'abord** (#13). C'est le nœud qui bloque l'emploi et le logement.
- **Ne rien supposer de connu.** Ce qui va de soi pour qui vit ici depuis des années ne va pas de soi pour elle.

### Ce qu'on ignore

Combien de personnes arrivent ainsi, et par où elles passent en premier. Ce qu'elle aurait voulu savoir le premier jour. Qui l'a orientée, et vers quoi.

---

## 3. L'intervenant — persona secondaire

> *Fondée sur les propositions d'un intervenant d'un organisme communautaire, transmises par écrit.*

### Sa situation

Il accompagne des personnes au quotidien et connaît le milieu de l'intérieur. **C'est lui qui a proposé la feuille de route du projet** : les sections « Spots pour dormir » et l'annuaire santé du `README.md` reprennent ses idées presque terme pour terme.

Il ne consulte pas pour lui-même. Il consulte pour **orienter quelqu'un**, souvent devant la personne, souvent dans l'urgence : le CLSC le plus proche, qui sert un souper ce soir.

Son intention pour les spots est explicite : permettre aux personnes d'**éviter le harcèlement policier**.

### Ce qu'il nous impose

- **Des coordonnées exactes, et appeler en un geste.** Il a besoin de certitude, pas d'à-peu-près.
- **Une information partageable.** Il doit pouvoir transmettre ce qu'il trouve à quelqu'un qui n'a pas de téléphone — c'est une piste sérieuse face au fait que les deux personnes rencontrées ont perdu le leur.
- **Ne pas confondre sa parole avec celle des personnes concernées.** Source de première main sur la pratique, mais **relais**. Voir la limite ci-dessous.

### La limite à garder en tête

En comparant les deux canaux, un écart net apparaît :

| Ce qui remonte par l'intervenant | Ce qui remonte en rencontre directe |
|---|---|
| des **services à trouver** — spots, CLSC, hôpitaux, organismes | des **choses perdues** — affaires, papiers, téléphone, médicaments — et du **revenu à gagner** |

Ni l'un ni l'autre n'a tort. On décrit à un organisme ce qu'un organisme peut régler ; le vol d'un téléphone ou l'envie de travailler comme laveur de vaisselle ne correspondent au guichet de personne, donc ça ne passe pas par ce canal.

**Les deux sources sont nécessaires et aucune ne remplace l'autre.**

### Ce qu'on ignore

À quelle fréquence il chercherait cette information, et sur quel appareil. Ce dont les autres intervenantes et intervenants auraient besoin — nous n'en avons qu'un.

**La V1 ne construit rien spécifiquement pour lui.** Ses besoins recoupent largement ceux des deux premières personas.

---

## 4. Qui nous n'avons pas rencontré

Cette section compte autant que les trois précédentes. **Une absence de donnée n'est pas une absence de besoin**, et sans cette liste le silence se lit comme un accord.

**Aucune femme.** Les deux personnes rencontrées sont désignées par « il » dans les notes. C'est le manque le plus lourd : l'itinérance des femmes est en grande partie invisible — hébergement chez des tiers, situations d'échange contraint — et les enjeux de sécurité y sont différents. Une application pensée à partir de deux hommes risque de passer à côté de la moitié du besoin.

**Aucune perspective autochtone.** Les personnes autochtones sont surreprésentées parmi les personnes en situation d'itinérance au Québec. Nous n'avons rien.

**Personne de non-francophone.** La V1 est en français. Nous ne savons pas qui cela exclut.

**Personne qui n'a aucun accès à un téléphone.** Les deux personnes rencontrées ont perdu le leur, mais nous avons parlé à des gens qui pouvaient nous parler. Celles et ceux que l'application ne rejoindra jamais ne sont, par construction, pas dans nos notes.

**Aucune personne jeune, ni âgée, spécifiquement.** Les besoins diffèrent aux deux extrémités.

**Personne rencontrée en hiver.** Les rencontres ont eu lieu en été. Le froid change tout.

---

## 5. Comment ce document évolue

**Il est provisoire.** Deux rencontres directes ne font pas une validation : ce qui converge sur deux personnes est un signal fort, pas une preuve.

Quand de nouvelles rencontres ont lieu (#10), ce document se met à jour ainsi :

- **La base factuelle en tête de chaque persona est actualisée** — « fondée sur N rencontres ». C'est la première chose à corriger, et la plus facile à oublier.
- **Une persona peut se scinder** si les personnes qu'elle couvre s'avèrent trop différentes, ou **fusionner** avec une autre si la distinction ne tient pas.
- **Une persona peut disparaître** si rien ne la confirme.
- **Le §4 rétrécit** à mesure qu'on rencontre les personnes qui y manquent — et il s'allonge chaque fois qu'on découvre un manque qu'on n'avait pas vu.

Ce qui ne change pas : rien n'entre ici qui ne vienne d'une source réelle.

---

## Sources

- Notes de deux rencontres directes, plus une troisième partielle, menées par un membre de la communauté de pratique
- Propositions d'un intervenant d'un organisme communautaire, transmises par messagerie privée
- `README.md` — feuille de route et principes directeurs
- Issues #5 à #9 et #12 à #17 — besoins documentés
- Issue #10 — cadre de la validation terrain, consentement, conservation des notes

Les notes brutes contiennent des noms, des lieux fréquentés, des parcours de vie et des problèmes de santé. **Elles n'entrent pas dans ce dépôt.** Le consentement des personnes rencontrées n'est pas documenté à ce jour ; ce document s'en tient donc à des éléments non rattachables à une personne.
