# PRD — App Itinérance, version 1

**Statut :** proposition à valider par la communauté de pratique
**Portée :** version 1 uniquement — la feuille de route complète reste décrite dans le [README](../README.md)
**Territoire :** agglomération de Québec
**Dernière mise à jour :** 13 août 2026

> **Un PRD par version.** Ce document décrit la V1 et ne sera pas réécrit pour la suite : la V2 aura son propre `docs/PRD-v2.md`. Celui-ci reste alors en place comme trace de ce qui avait été décidé, et de pourquoi — y compris les décisions qui se révéleront mauvaises.

---

## Qu'est-ce qu'un PRD, et pourquoi celui-ci

*Cette section s'adresse à celles et ceux qui découvrent le format. Si vous le connaissez, passez au §1.*

**PRD** veut dire *Product Requirements Document* — document d'exigences produit. C'est le document qui répond à **quoi, pour qui et pourquoi**, avant qu'on écrive du code. Il tient en une phrase : *ce qu'on construit, pour qui, et ce qu'on ne construit pas.*

### À quoi il sert concrètement

**Il met les décisions par écrit pour qu'on puisse les contester.** C'est sa vraie fonction. Une décision prise dans une conversation se perd, se déforme, et se redécouvre trois mois plus tard quand elle coûte cher à changer. Écrite, elle a un endroit où être discutée.

**Il rend le désaccord possible.** Tant que le périmètre reste implicite, chacun travaille sur sa propre version du projet sans le savoir. Ce document expose la sienne — notamment au §2, où il propose de reporter « Spots pour dormir » après la V1. Si l'équipe n'est pas d'accord, tant mieux : c'est exactement ce à quoi il sert.

**Il protège contre l'élargissement silencieux.** Une V1 qui n'a pas de frontière écrite n'est jamais finie. Le §5 dit ce qui n'entre pas, et c'est la partie la plus utile du document.

**Il nomme ce qu'on ne sait pas.** Le §10 liste huit points sans réponse. Les écrire évite de les confondre avec des choses déjà tranchées.

### Ce que ce document n'est pas

| Ce n'est pas… | …et donc |
|---|---|
| un **cahier des charges technique** | il ne choisit pas la stack, le langage ni la base de données (c'est le point 2 du §10) |
| une **maquette** | il ne conçoit aucun écran ; il dit ce qu'ils doivent permettre |
| un **plan de projet** | aucune date, aucune tâche, aucune estimation |
| une **décision prise** | tout ici est une **proposition** à valider par la communauté de pratique |
| un **substitut à la validation terrain** | rien ne remplace le fait d'aller demander aux personnes concernées (#10) |

### Pourquoi ce projet en a besoin

Le `README.md` décrit une feuille de route complète — sept sections, de « Spots pour dormir » au calendrier d'activités. Mais rien n'y dit **ce qui sort en premier**, ni à quelles conditions, ni ce qu'on accepte de laisser de côté pour y arriver.

Avec des personnes bénévoles, contributrices par intermittence, ce flou se paie vite : deux personnes peuvent travailler des semaines en croyant construire la même chose.

### Comment le lire

| Vous avez… | Lisez |
|---|---|
| **5 minutes** | §1 Résumé, §2 la décision à trancher, §5 ce qui est exclu |
| **envie de contester quelque chose** | §2 et §10 — c'est là que sont les choix discutables |
| **l'intention de développer** | §6 contraintes, §7 le contenu de la V1, §8 les données |
| **un doute sur d'où ça sort** | §13 les sources, qui distingue ce qui est documenté de ce qui est proposé |

### Comment il évolue

Comme le code : par pull request, discutée en issue. Il n'appartient à personne en particulier et **il a vocation à être corrigé**. Il l'a d'ailleurs déjà été — le §12 attribuait la feuille de route à l'équipe alors qu'elle vient d'un intervenant.

Quand une décision du §10 est tranchée, elle sort de la liste et rejoint le corps du document. Quand une hypothèse est démentie par le terrain, c'est le document qui a tort, pas le terrain.

---

## 1. Résumé

L'information dont ont besoin les personnes en situation d'itinérance existe déjà : elle est publiée par les CLSC, les hôpitaux, les organismes communautaires, les refuges. Elle est simplement dispersée sur des dizaines de sites, souvent périmée, et pratiquement inaccessible depuis un téléphone sans forfait de données.

La version 1 ne cherche pas à créer de l'information nouvelle. Elle rassemble l'information existante et la rend **utilisable hors ligne, sans compte, en quelques gestes**, sur un appareil modeste.

Concrètement, la V1 répond à quatre questions du quotidien :

- Où est-ce que je peux manger aujourd'hui ?
- Où est-ce que je peux dormir au chaud ce soir ?
- Où est-ce que je peux me faire soigner ?
- Quel organisme peut m'aider pour ce problème précis ?

---

## 2. La décision à valider en priorité

**La V1 proposée ne contient pas « Spots pour dormir »**, alors que c'est la seule fonctionnalité déjà prototypée. Ce choix est délibéré et doit être tranché par l'équipe avant tout développement.

**Pourquoi la reporter.** C'est la fonctionnalité la plus risquée du projet, pour trois raisons cumulées :

1. **Elle peut produire exactement l'inverse de son but.** L'intention d'origine est explicite : la fonctionnalité a été proposée pour permettre aux personnes **d'éviter le harcèlement policier** (§13). Or une liste publique des endroits tolérés est lisible par tout le monde, y compris par celles et ceux qui décident de la tolérance. Rendre public qu'un endroit est toléré est le meilleur moyen qu'il cesse de l'être — et l'application deviendrait une carte des lieux à évacuer. Le but est juste ; c'est le fait de le publier ouvertement qui le retourne.
2. **Elle suppose une politique de modération qui n'existe pas.** Le mockup accepte des commentaires anonymes sans garde-fou : rien n'empêche le harcèlement, la désignation de personnes, ou les fausses alertes.
3. **Elle exige une infrastructure que la V1 n'a pas besoin d'avoir.** Contributions en temps réel, péremption automatique des statuts, synchronisation hors ligne — là où le reste de la V1 tient sans serveur d'écriture.

**Pourquoi le socle de référence d'abord.** Il sert des besoins de survie immédiats, repose sur des données vérifiables auprès de leur source, fonctionne entièrement hors ligne, et ne met personne en danger s'il fuite. Il est aussi le seul moyen d'aller valider l'application auprès du terrain sans avoir à assumer un risque avant même d'avoir un utilisateur.

**Si l'équipe préfère inclure Spots dans la V1**, c'est un choix défendable — c'est l'identité du projet et le mockup existe. Mais alors deux chantiers deviennent bloquants pour la sortie : la politique de modération et de péremption, et la validation auprès de personnes ayant une expérience vécue. La date de mise en ligne dépendra d'eux.

Le reste de ce document décrit la V1 sans Spots.

---

## 3. Pour qui

**Personne principale — celle qui utilise l'application dans la rue.**
Téléphone d'entrée de gamme, souvent en fin de batterie. Forfait de données limité ou absent ; le wifi est occasionnel, dans un organisme ou un café. L'application est consultée debout, dehors, parfois au froid, parfois de nuit, parfois en situation de stress. Le besoin est immédiat et concret : manger dans les prochaines heures, dormir dans les prochaines heures.

Cela impose des conséquences directes sur le produit : **tout doit être disponible hors ligne**, les cibles tactiles doivent être grandes, le texte lisible sans effort, et l'information utile doit apparaître sans navigation profonde.

**Personne secondaire — l'intervenante ou l'intervenant.**
Travailleuse de rue, intervenant d'organisme, personne bénévole. Utilise l'application pour orienter quelqu'un : « le CLSC le plus proche », « qui sert un souper ce soir ». A besoin des coordonnées exactes et de pouvoir appeler immédiatement. Ses besoins recoupent largement ceux de la personne principale ; **la V1 ne construit rien de spécifique pour elle**.

**Personne contributrice — celle qui tient l'information à jour.**
Bénévole ou membre d'un organisme. En V1, elle ne passe pas par l'application : elle met à jour les données par une contribution au dépôt (voir §8).

---

## 4. Objectifs

1. **Rendre trouvable en moins d'une minute** l'information de survie du jour — un repas, un lit, un service de santé — depuis un téléphone sans réseau.
2. **Publier une information exacte et datée**, dont on peut voir quand elle a été vérifiée pour la dernière fois.
3. **Ne demander aucune contrepartie** : pas de compte, pas d'identité, pas de collecte de données.
4. **Obtenir un premier retour du terrain** auprès de personnes ayant une expérience vécue, avant d'aller plus loin.

### Comment on saura que c'est réussi

Les seuils restent à fixer avec l'équipe ; ce qui compte ici est **ce qu'on mesure**, pas encore la cible.

| Ce qu'on vérifie | Comment |
|---|---|
| L'information est trouvable | Test d'usage : trouver un repas servi aujourd'hui, en mode avion, sans aide |
| L'information est exacte | Part des fiches vérifiées auprès de leur source dans les 90 derniers jours |
| L'application est utilisable hors ligne | Parcours complet en mode avion après une première visite |
| L'application est accessible | Vérification WCAG 2.2 AA, plus un test réel au lecteur d'écran et au clavier |
| Le terrain valide | Nombre de personnes ayant une expérience vécue ayant testé, et leurs retours |

Ce que la V1 ne mesure **pas** : aucune statistique d'usage n'est collectée. Pas de nombre d'ouvertures, pas de pages vues, pas de parcours. Le contact avec les organismes et les tests d'usage remplacent l'analytique. C'est un coût assumé (§6).

---

## 5. Hors périmètre de la V1

Explicitement exclus, pour éviter que le périmètre ne dérive :

- **Spots pour dormir** — reporté, voir §2.
- **Calendrier mensuel des activités** — utile, mais pas vital ; demande une collecte continue auprès de nombreux organismes.
- **Registre des travailleurs et travailleuses de rue** — publier les coordonnées de personnes physiques exige leur consentement explicite et un moyen de retrait. À traiter séparément.
- **Comptes, profils, messagerie, notifications.**
- **Géolocalisation continue en arrière-plan.** La position peut être demandée ponctuellement pour trier par proximité, jamais suivie.
- **Analytique et télémétrie tierces.**
- **Territoires hors agglomération de Québec.**
- **Multilinguisme.** La V1 est en français (fr-CA). L'anglais et les autres langues sont un vrai besoin, traité plus tard.
- **Contribution de contenu depuis l'application.** En V1, les données se mettent à jour par le dépôt.

---

## 6. Contraintes non négociables

Ces règles priment sur toute considération de design ou de calendrier. Une contribution qui les enfreint ne peut pas être fusionnée.

**Langage respectueux.** On écrit « personnes en situation d'itinérance » ou « personnes vivant de la précarité ». Jamais « itinérant » ni « itinérante » — ni dans l'interface, ni dans le code, ni dans les noms de fichiers, de variables ou d'URL.

**Accessibilité.** Cibles tactiles d'au moins 56 px. Taille de texte de base 18 px, redimensionnable. Contraste élevé. **Une information n'est jamais portée par la couleur seule** : toujours doublée d'une icône et d'un libellé texte. Navigation complète au clavier et au lecteur d'écran. `prefers-reduced-motion` respecté. Niveau visé : WCAG 2.2 AA.

**Anonymat.** Aucun compte, aucune inscription, aucune adresse courriel, aucun numéro de téléphone demandé — ni pour consulter, ni plus tard pour contribuer. Aucune donnée identifiante n'est collectée ni stockée.

**Hors ligne d'abord.** L'application doit rester pleinement utile sans réseau. Une connexion absente est le cas normal, pas l'exception ; c'est le réseau qui est l'exception.

**Sobriété.** L'application doit se charger sur un appareil modeste et une connexion lente, et ne pas consommer le forfait de données. Chaque dépendance externe se justifie.

**Sécurité des personnes.** Aucune télémétrie, aucun service tiers qui verrait l'usage des personnes, aucune donnée permettant de localiser une personne. Cette contrainte est la raison pour laquelle il n'y a pas d'analytique (§4).

**Avertissement d'urgence.** La mention « Info communautaire · Peut changer vite · Urgence : 911 » reste visible en permanence. L'application ne remplace ni les services d'urgence, ni les travailleuses et travailleurs de rue, ni les organismes.

---

## 7. Ce que contient la V1

Quatre sections, correspondant aux sections de la feuille de route du README. **Les deux annuaires restent distincts**, comme le prévoit le README : l'annuaire santé et services d'un côté, l'annuaire des organismes communautaires de l'autre.

### 7.1 Aujourd'hui — écran d'accueil

C'est l'écran qui s'ouvre au lancement, parce qu'il répond au besoin le plus fréquent.

Il présente :
- **Les repas servis aujourd'hui** : organisme, adresse, heure de service, prix, conditions d'accès s'il y en a. Triés par heure, ceux à venir en premier, ceux déjà passés relégués.
- **La météo du jour** : température, ressenti, précipitations, et surtout la **température de la nuit à venir**, qui conditionne directement le besoin d'hébergement. Un avertissement de froid extrême doit être mis en avant.

La météo est la seule donnée de la V1 qui exige le réseau. Hors ligne, l'écran affiche la dernière météo connue avec sa date, jamais une donnée périmée présentée comme actuelle. Les repas, eux, restent disponibles hors ligne.

**À trancher :** la source météo. Elle doit être gratuite, sans clé d'API exposée dans une application publique, et de préférence publique (Environnement Canada). À défaut, un relais minimal côté serveur.

### 7.2 Hébergement

Liste des lieux d'hébergement temporaire ou d'urgence, avec pour chacun : adresse, jours et heures d'ouverture, modalités d'inscription, tarifs, conditions d'accès, public accueilli, et présence ou non d'un service d'accueil de nuit.

**Le nombre de places disponibles n'est pas dans la V1.** Cette information change dans la journée et se périme en quelques heures ; l'afficher à partir de données statiques serait pire que ne rien afficher, parce qu'une personne pourrait se déplacer pour rien par temps froid. Elle sera traitée quand une source fiable et à jour aura été identifiée — soit les organismes eux-mêmes, soit la communauté avec une politique de fraîcheur explicite.

### 7.3 Annuaire santé et services

CLSC, centres hospitaliers, lieux de consommation supervisée, cliniques accessibles sans rendez-vous. Pour chaque fiche : services offerts, adresse, téléphone, site web, horaires, et conditions d'accès (carte d'assurance maladie exigée ou non — un point déterminant pour ce public).

### 7.4 Annuaire des organismes communautaires

Organismes et entreprises communautaires pouvant aider, de près ou de loin. Pour chaque fiche : mission en une phrase compréhensible, services offerts, adresse, téléphone, site web, horaires.

### 7.5 Ce qui est commun aux quatre sections

- **Conditions d'accès mises au premier plan** — voir ci-dessous. C'est l'apport principal des premières rencontres de terrain.
- **Filtre par quartier** et tri par proximité si la personne autorise la localisation ponctuelle.
- **Indicateur « ouvert maintenant »** calculé à partir des horaires.
- **Appeler en un geste** depuis une fiche, et **ouvrir l'itinéraire** dans l'application de cartes de l'appareil.
- **Date de dernière vérification** affichée sur chaque fiche. Une fiche non vérifiée depuis longtemps le dit clairement plutôt que de laisser croire qu'elle est à jour.
- **Recherche texte** sur l'ensemble des fiches.

### 7.6 Les conditions d'accès sont l'information décisive

Les premières rencontres de terrain (§13) convergent sur un point que ce document avait sous-estimé : **ce qui détermine où une personne se rend n'est ni l'adresse ni l'horaire, mais les conditions d'entrée.**

Deux exemples entendus : un service impose la douche à l'arrivée, un autre ne l'impose pas mais n'accueille que huit heures avant de remettre dehors. C'est cet écart qui décide, pas la distance. Autre cas : une personne vit avec son animal, que la plupart des hébergements refusent — elle ne renonce pas à l'animal, elle renonce à l'hébergement.

Ces informations ne peuvent donc pas être reléguées en note de bas de fiche. Elles doivent être **structurées, filtrables et visibles avant de se déplacer** :

- pièce d'identité ou carte d'assurance maladie exigée ou non
- **durée d'accueil** — quelques heures, une nuit, un mois, prolongeable ou non
- obligations à l'arrivée (douche, inscription préalable, heure limite)
- **animaux acceptés ou non**, et existence d'une garde temporaire
- public accueilli et motifs de refus courants
- possibilité de **laisser ses affaires en sécurité** pendant le séjour

Un déplacement inutile n'est pas une contrariété : il coûte de l'énergie, du temps, et parfois une nuit dehors.

---

## 8. Comment les données vivent

**Proposition : les données sont versionnées dans le dépôt et livrées avec l'application.** Des fichiers structurés (JSON), relus en pull request, embarqués dans l'application au déploiement.

Ce choix découle directement des contraintes du §6 : il rend le fonctionnement hors ligne natif plutôt que rapporté, supprime le besoin d'un serveur et donc son coût et sa maintenance, rend toute modification traçable et relisible, et évite toute base de données contenant des informations sensibles. Son prix : la mise à jour passe par un déploiement, ce qui convient à des données de référence qui évoluent en semaines, et ne conviendra pas aux données temps réel des versions suivantes.

**Structure d'une fiche.** Identifiant stable, nom, organisme responsable, adresse, coordonnées géographiques, quartier, téléphone, site web, description, services offerts, horaires réguliers, exceptions (jours fériés, fermetures saisonnières), tarifs, date de dernière vérification et par qui.

Et surtout les **conditions d'accès du §7.6**, en champs structurés plutôt qu'en texte libre — pièce d'identité exigée, durée d'accueil, obligations à l'arrivée, animaux, public accueilli, entreposage des affaires. C'est ce qui rend le filtrage possible : « ouvert cette nuit, accepte les animaux, sans pièce d'identité » est une requête réaliste, et elle est impossible si l'information dort dans une phrase.

Les horaires sont le point technique délicat : il faut représenter une récurrence hebdomadaire **et** ses exceptions. À traiter dès la conception du format, pas après.

**Sources à confirmer.** Aucune source n'est encore retenue. À explorer, en vérifiant pour chacune la licence de réutilisation, la couverture réelle de l'agglomération de Québec et la fréquence de mise à jour : les données ouvertes de la Ville de Québec et du gouvernement du Québec, les répertoires de services communautaires existants, les regroupements régionaux en itinérance, et les organismes eux-mêmes. Si aucune ne convient, la saisie manuelle vérifiée reste possible — mais il faut alors décider qui s'en charge dans la durée.

**Vérification.** Chaque fiche porte sa date de dernière vérification. Un rythme de re-vérification doit être fixé, ainsi que ce qu'affiche l'application quand une fiche dépasse ce délai.

---

## 9. Exigences non fonctionnelles

- **Hors ligne** — toute la V1 sauf la météo fonctionne sans réseau, dès la deuxième visite.
- **Installable** sans passer par un magasin d'applications, et utilisable directement depuis un navigateur.
- **Léger** — le poids de la première visite doit être plafonné explicitement, en pensant à une connexion lente et à un forfait limité.
- **Résistant** — une donnée manquante n'empêche jamais d'afficher le reste d'une fiche.
- **Lisible dehors** — contrastes pensés pour la lumière du jour ; le mode sombre ne doit pas dégrader la lisibilité de nuit.
- **Aucun appel réseau vers un tiers** en dehors de la source météo et des tuiles de carte, si carte il y a.

---

## 10. Ce qui reste à trancher

Ces points bloquent le développement et n'ont pas de réponse aujourd'hui.

1. **Le périmètre de la V1 lui-même** — Spots dedans ou dehors (§2).
2. **La stack technique** — le README la dit non choisie ; le mockup est en HTML/CSS/JS natif servi en statique. Décider si le mockup est jetable ou s'il est la base.
3. **La licence** — aucun fichier `LICENSE` n'existe. Sans licence explicite, le code est en droit d'auteur exclusif, ce qui contredit le principe de logiciel libre affiché.
4. **L'hébergement et les accès** — où l'application est déployée, et qui détient les accès de production.
5. **Les sources de données et leur licence de réutilisation** (§8).
6. **La source météo** (§7.1).
7. **Qui tient les données à jour dans la durée**, et à quel rythme les fiches sont re-vérifiées.
8. **Le cadre de la validation terrain** — par quels organismes passer, et selon quelles règles éthiques (consentement, anonymat, dédommagement du temps donné). Des rencontres ont déjà eu lieu (§13) **avant** que ce cadre soit fixé ; il faut le rattraper.
9. **Où vivent les notes de terrain**, qui y a accès, et combien de temps elles sont conservées. Elles contiennent des données personnelles sensibles et **ne doivent pas entrer dans le dépôt**. À trancher avant d'en accumuler davantage.
10. **Les trois besoins découverts sur le terrain et absents de la feuille de route** — garder ses affaires, refaire ses papiers, trouver du travail (§12). Entrent-ils dans la V1, sachant que ce sont les plus cités ?

---

## 11. Risques

| Risque | Effet | Ce qu'on fait |
|---|---|---|
| Les données périment et l'application devient trompeuse | Une personne se déplace pour rien, par temps froid — la confiance est perdue et ne revient pas | Date de vérification visible sur chaque fiche ; rythme de re-vérification fixé ; mention explicite quand une fiche est ancienne |
| Personne ne maintient les données après la sortie | L'application meurt en quelques mois | Trancher le point 7 du §10 **avant** la mise en ligne, pas après |
| L'application est conçue sans les personnes concernées | On construit ce qu'on imagine du besoin, pas le besoin | Validation terrain avant la mise en ligne ; le mockup est déjà testable tel quel |
| Elle est perçue comme un outil de surveillance | Rejet par le public visé, et rejet par les organismes qui feraient le lien | Aucune collecte, aucun compte, code ouvert et vérifiable — et c'est aussi ce qui motive le report de Spots (§2) |
| Absence de licence | Le code ne peut légalement être ni réutilisé ni redistribué | Point 3 du §10 |
| Le périmètre s'élargit en cours de route | La V1 ne sort jamais | §5 fait foi ; toute addition passe par une décision explicite |
| **Le public visé n'a pas de téléphone** | L'application ne rejoint pas celles et ceux qui en ont le plus besoin | Les deux personnes rencontrées se sont fait voler leur téléphone (§12). Prévoir que l'information soit utilisable **par un tiers** — intervenante, organisme, pair — et pas seulement en autonomie. Question ouverte, pas résolue |
| Les notes de terrain fuient ou sont conservées n'importe où | Préjudice direct à des personnes vulnérables, et rupture de confiance avec les organismes | Point 9 du §10 à trancher maintenant ; rien d'identifiant dans le dépôt (§13) |

---

## 12. Trois besoins que la feuille de route ne couvre pas

Les premières rencontres de terrain (§13) ont fait ressortir trois besoins qui **n'apparaissent ni dans le `README.md`, ni dans les versions antérieures de ce document**.

### Pourquoi ils manquaient — l'écart entre deux canaux

La feuille de route du README ne sort pas de notre imagination : elle reprend les propositions d'un **intervenant d'un organisme communautaire**, qui relayait ce qu'il entendait des personnes qu'il accompagne (§13). C'est une source sérieuse, et c'est la meilleure qu'on avait.

Mais en comparant les deux canaux, un écart net apparaît :

| | Ce qui remonte par l'intervenant | Ce qui remonte en rencontre directe |
|---|---|---|
| Nature | des **services à trouver** — spots, CLSC, hôpitaux, organismes, intervenants | des **choses perdues** — affaires, papiers, téléphone, médicaments — et du **revenu à gagner** |
| Point de vue | ce que l'organisme peut offrir, et ce qu'on lui demande | ce qui occupe la personne quand on ne lui demande rien de précis |

Ce n'est pas que l'intervenant se soit trompé. C'est qu'on décrit à un organisme ce qu'un organisme peut régler. Le vol d'un téléphone, des papiers à refaire, l'envie de travailler comme laveur de vaisselle : ça ne correspond au guichet de personne, donc ça ne remonte pas par ce canal.

**La conséquence pour la méthode** est plus importante que la liste elle-même : les deux canaux ne sont pas redondants, et aucun ne remplace l'autre. Il faut continuer les deux.

**Garder ses affaires.** Les deux personnes rencontrées ont été volées, et les deux en ont parlé spontanément — pour l'une, ce fut la toute première chose dite. Ce qui disparaît enclenche le reste : sans téléphone on n'est pas rappelé pour un emploi, sans papiers plus rien n'avance, sans médicaments il faut refaire une démarche de santé. Un cas rapporté n'est même pas un vol : des affaires sorties pendant une absence lors d'un séjour en hébergement, et tout est perdu.

**Refaire ses papiers.** Sans papiers : pas d'embauche, pas de bail, pas de prestation. Et les refaire demande des papiers, une adresse postale, parfois de l'argent — la boucle se referme. Un cas rencontré cumule : les cartes de compétence d'un métier de la construction ont été volées avec le reste, ce qui bloque directement l'accès au métier.

**Travailler.** Les deux personnes veulent un emploi, et les deux gagnent déjà un peu d'argent par leurs propres moyens. Ce n'est pas une demande d'aide, c'est une demande de travail — et ce qui bloque est matériel : papiers, adresse, téléphone où être joint, moyen de se présenter propre.

Deux autres besoins, plus circonscrits, ressortent aussi : **laver ses vêtements**, nommé explicitement au même rang qu'un endroit sûr où dormir, et **s'orienter en arrivant d'une autre ville** — sans réseau de bouche-à-oreille, au moment de vulnérabilité maximale. Ce dernier est peut-être le meilleur argument en faveur d'une application : pour qui vit ici depuis des années, le réseau humain bat n'importe quel outil ; pour qui arrive, il n'existe pas.

**Ce document ne tranche pas** leur entrée en V1 — c'est le point 10 du §10. Il acte qu'ils existent, qu'ils sont les plus cités, et qu'ils ne peuvent pas être ignorés au motif qu'ils n'étaient pas prévus.

---

## 12 bis. Après la V1

Dans l'ordre de priorité proposé, à revoir selon les retours du terrain :

1. **Spots pour dormir**, une fois la politique de modération, de péremption et de fraîcheur tranchée, et une fois la validation terrain faite.
2. **Places disponibles en hébergement**, quand une source fiable existe (§7.2).
3. **Calendrier mensuel des activités.**
4. **Registre des travailleuses et travailleurs de rue**, avec consentement explicite et droit de retrait.
5. **Multilinguisme**, à commencer par l'anglais.
6. **Contribution depuis l'application**, qui suppose tout l'appareillage de modération.

---

## 13. Sources de ce document

- `README.md` — feuille de route, principes directeurs, avertissement
- `mockup/` — prototype « Spots pour dormir » : parcours, tokens de design, choix d'accessibilité
- Historique du dépôt — 3 pull requests fusionnées, 3 personnes contributrices, dépôt créé le 22 juillet 2026
- **Notes de rencontres de terrain** — deux entrevues, plus une troisième partielle, menées par un membre de la communauté de pratique
- **Propositions d'un intervenant** d'un organisme communautaire de Québec, transmises par messagerie privée — relayant ce qu'il entend des personnes qu'il accompagne. **C'est la source de la feuille de route du `README.md`** : les deux sections « Spots pour dormir » et « Annuaire des ressources de santé et de services » en reprennent le contenu presque terme pour terme, registre des travailleuses et travailleurs de rue compris

### Sur les notes de terrain

Elles sont la source la plus précieuse de ce document et la seule qui ne vienne pas de nous. Trois précautions les entourent :

**Rien d'identifiant n'apparaît ici**, ni dans les issues du dépôt. Les notes brutes contiennent des noms, des lieux fréquentés, des parcours de vie et des problèmes de santé. Elles ne doivent pas entrer dans le dépôt, ni public ni privé, tant que le point 9 du §10 n'est pas tranché.

**Le consentement n'est pas documenté.** Les rencontres ont eu lieu avant que le cadre éthique soit fixé. Ce qui est repris ici est volontairement limité à des besoins généraux, non rattachables à une personne. Si le consentement est établi plus tard, on pourra en dire davantage ; l'inverse n'est pas possible.

**Deux entrevues ne font pas une validation.** Ce qui converge sur deux personnes est un signal fort, pas une preuve. Les besoins du §12 doivent être reposés à d'autres avant d'être traités comme acquis. Une personne rencontrée a d'ailleurs manifesté le souhait de participer au projet — c'est la meilleure suite possible, et elle relève du cadre à fixer, pas de l'improvisation.

---

Tout ce qui n'est pas issu de ces sources est une **proposition** de l'auteur de ce document, à valider par la communauté de pratique. Les points du §10 sont explicitement laissés ouverts.
