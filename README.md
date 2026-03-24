# Workshop 09 — Automatisation n8n : Qualification de Prospects B2B

---

## Prérequis

Avant de commencer, assure-toi d'avoir les éléments suivants :

- **Docker** et **Docker Compose** installés sur ta machine
- Un **compte Notion** (gratuit suffisant)
- Un **serveur Discord** sur lequel tu as les droits administrateur

---

## Démarrage rapide

1. Clone le dépôt et navigue dans le dossier du workshop :
   ```bash
   git clone <repo-url>
   cd n8n
   ```

2. Lance l'environnement n8n via le script de démarrage (utilise `docker-compose.yml` en arrière-plan) :
   ```bash
   ./start.sh
   ```

3. Ouvre ton navigateur et accède à l'interface n8n :
   ```
   http://localhost:5678
   ```

---

## Importer le workflow

1. Dans l'interface n8n, clique sur le **menu burger** (icône en haut à gauche)
2. Sélectionne **Import from File**
3. Choisis le fichier `workflow.json` présent dans ce dossier
4. Clique sur **Save** pour enregistrer le workflow importé

---

## Configuration Discord

### Créer un webhook Discord

1. Ouvre les paramètres de ton serveur Discord : **Server Settings**
2. Va dans **Integrations** → **Webhooks**
3. Clique sur **New Webhook**
4. Donne-lui un nom, sélectionne le salon cible, puis clique sur **Copy Webhook URL**
5. Dans n8n, définis cette URL comme valeur de la variable d'environnement `DISCORD_WEBHOOK_URL`

> L'URL a la forme : `https://discord.com/api/webhooks/<ID>/<TOKEN>`

---

## Configuration Notion

### Créer une intégration Notion

1. Rends-toi sur [notion.so/my-integrations](https://www.notion.so/my-integrations)
2. Clique sur **New integration**, donne-lui un nom et valide
3. Copie l'**API Key** (commence par `secret_`)

### Partager la base de données avec l'intégration

1. Ouvre la base de données Notion que tu veux utiliser
2. Clique sur les **trois points** en haut à droite → **Add connections**
3. Recherche et sélectionne ton intégration

### Récupérer le Database ID

L'URL d'une page Notion ressemble à :
```
https://www.notion.so/MonEspace/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx?v=...
```
La chaîne hexadécimale de **32 caractères** entre le dernier `/` et le `?` est ton **Database ID**.

Définis cette valeur comme `NOTION_DATABASE_ID` dans les variables d'environnement n8n.

---

## Credentials n8n pour Notion

1. Dans n8n, va dans **Settings** → **Credentials**
2. Clique sur **New**
3. Recherche et sélectionne **Notion API**
4. Colle ton **API Key** (`secret_...`) dans le champ prévu
5. Sauvegarde la credential et associe-la au noeud Notion dans le workflow

---

## Logique de scoring

Le workflow attribue un score à chaque prospect entrant selon les critères suivants :

| Critère | Points |
|---|---|
| employees >= 10 | +30 |
| employees >= 50 | +20 (bonus cumulatif) |
| Domaine pro (pas webmail) | +30 |
| Nom entreprise > 3 caractères | +20 |
| **Seuil de qualification** | **>= 50** |

Les domaines considérés comme **webmail** (non professionnels) sont : `gmail.com`, `yahoo.fr`, `yahoo.com`, `hotmail.com`, `outlook.com`.

Un prospect dont le score est **supérieur ou égal à 50** est considéré comme **qualifié** et déclenche l'envoi d'une notification Discord ainsi que l'ajout d'une entrée dans Notion. Dans le cas contraire, le workflow retourne un message de rejet.

---

## Tester le workflow

Un script de test est fourni pour simuler des appels entrants au webhook :

```bash
./test-webhook.sh
```

Ce script envoie deux cas de test :

- **Cas 1 — Prospect qualifié** : un contact avec un email professionnel, une entreprise de plus de 3 caractères et suffisamment d'employés pour dépasser le seuil de 50 points. Le workflow doit emprunter la branche `TRUE` et envoyer une notification Discord + créer une entrée Notion.
- **Cas 2 — Prospect non qualifié** : un contact avec un email webmail, un nom d'entreprise trop court et peu d'employés. Le score reste en dessous de 50 et le workflow emprunte la branche `FALSE` pour retourner un message de rejet.

Consulte `test-cases.md` pour le détail des calculs de score de chaque cas.

---

## Troubleshooting

### Le webhook ne reçoit pas les requêtes

- Vérifie que n8n est bien en cours d'exécution (`docker compose ps`)
- En mode test (workflow non activé), utilise le chemin `/webhook-test/` à la place de `/webhook/`

### Erreur de credential Notion

- Assure-toi que la base de données Notion est bien **partagée avec ton intégration** (cf. section Configuration Notion)
- Vérifie que l'API Key collée est correcte et commence par `secret_`

### Erreur 404 sur le webhook Discord

- L'URL du webhook a peut-être été supprimée ou régénérée
- Retourne dans **Server Settings → Integrations → Webhooks**, régénère une nouvelle URL et mets à jour `DISCORD_WEBHOOK_URL`

### Erreur d'exécution sur un noeud

- Vérifie la syntaxe des expressions n8n : les expressions dynamiques s'écrivent avec `{{ }}` (ex. `{{ $json.email }}`)
- Si tu saisis une valeur fixe, ne mets pas `=` devant — ce préfixe active le mode expression
- Ouvre le panneau d'exécution du noeud pour lire le message d'erreur complet
