# Portail web du support de proximité

> Projet réalisé pendant mon stage de technicien support de proximité chez **Fnac Darty** (siège d'Ivry-sur-Seine, début 2026), dans le cadre de ma deuxième année de BUT en Informatique (IUT de Villetaneuse).

L'équipe support utilisait chaque jour une multitude de sites (outil de tickets ITSM, messagerie, Teams, cartographie des étages, portail cloud, RH…). Ces liens étaient éparpillés, et cela freinait surtout les nouveaux arrivants. J'ai proposé un **portail local** qui regroupe toutes ces ressources sur une seule page. Il a été présenté en réunion, ajusté selon les retours de l'équipe, puis **adopté comme outil quotidien**.

![Portail](docs/portail.png)

## Fonctionnalités

- **Tableau de bord** en 3 catégories : *Outils de travail*, *Administration & RH* et *Aide* (assistant IA).
- **Cartographie optimisée** : avant, il fallait modifier l'URL à la main pour passer d'un étage ou d'un bâtiment à l'autre. Une simple liste déroulante, groupée par bâtiment, ouvre maintenant directement le plan voulu dans un nouvel onglet.
- **Code volontairement simple** (HTML et CSS uniquement) et **commenté**. Des modèles prêts à copier, en bas de `index.html`, permettent d'ajouter une carte ou une catégorie. N'importe quel membre de l'équipe peut ainsi faire évoluer le portail après mon départ, sans connaissances en programmation.

![Cartographie](docs/cartographie.png)

## Contenu du dépôt

```
index.html                  Portail (tableau de bord de l'équipe)
cartographie.html           Sélecteur bâtiment / étage
css/                        Styles
scripts/maintenance-poste.ps1   Commandes PowerShell utilisées au quotidien
docs/                       Captures d'écran
```

### Scripts PowerShell

[`scripts/maintenance-poste.ps1`](scripts/maintenance-poste.ps1) regroupe les commandes que j'utilisais sur le terrain :

- **Diagnostic des batteries** avec `powercfg /batteryreport`. J'ai proposé de remplacer les appréciations subjectives (« Bon », « Moyen ») par un pourcentage objectif :
  **Santé (%) = Full Charge Capacity / Design Capacity × 100**.
  Ce pourcentage sert à décider entre remise en service, reconditionnement ou recyclage.
- **Mise à jour des postes après masterisation** avec le module `PSWindowsUpdate`, et réinitialisation de l'agent Windows Update en cas de blocage.

## Utilisation

Aucune installation n'est nécessaire : ouvrez `index.html` dans un navigateur, ou placez le dossier sur un partage réseau accessible à l'équipe, comme pendant le stage. Pour adapter le portail, remplacez les liens `#` et `https://cartographie.exemple.fr/...` par vos propres adresses.

## 🔒 Confidentialité

Cette version est une **reconstitution anonymisée** du portail déployé en interne. Toutes les adresses internes de l'entreprise (outil ITSM, cartographie, portails RH), les noms des bâtiments et les liens privés ont été **remplacés par des exemples**, pour la sécurité de l'entreprise et la confidentialité de ses collaborateurs. La structure, le design et le fonctionnement sont identiques à l'original.

---
*Auteur : Kadir Cassel - BUT Informatique, IUT de Villetaneuse*
