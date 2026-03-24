# Test Cases — Qualification Prospects B2B

---

## Règles de scoring

| Critère | Points |
|---|---|
| `employees >= 10` | +30 |
| `employees >= 50` (bonus cumulatif) | +20 |
| Domaine non webmail | +30 |
| `company.length > 3` | +20 |
| **Seuil de qualification** | **>= 50** |

Domaines webmail exclus : `gmail.com`, `yahoo.fr`, `yahoo.com`, `hotmail.com`, `outlook.com`

---

## Test Case 1 — Alice Martin (prospect qualifié)

**Input**

| Champ | Valeur |
|---|---|
| firstName | Alice |
| lastName | Martin |
| email | alice@startup.io |
| company | TechStartup |
| employees | 45 |

**Calcul du score**

| Règle | Résultat | Points |
|---|---|---|
| Domaine `startup.io` — pas webmail | oui | +30 |
| `employees = 45 >= 10` | oui | +30 |
| `employees = 45 >= 50` (bonus) | non | +0 |
| `company = "TechStartup"`, longueur 10 > 3 | oui | +20 |
| **Score total** | | **80 / 100** |

**Résultat attendu**

- `qualified`: `true` (80 >= 50)
- Branche empruntée : **TRUE** → notification Discord + création entrée Notion

---

## Test Case 2 — Bob Dupont (prospect non qualifié)

**Input**

| Champ | Valeur |
|---|---|
| firstName | Bob |
| lastName | Dupont |
| email | bob@gmail.com |
| company | Bob |
| employees | 2 |

**Calcul du score**

| Règle | Résultat | Points |
|---|---|---|
| Domaine `gmail.com` — webmail | oui (exclu) | +0 |
| `employees = 2 >= 10` | non | +0 |
| `employees = 2 >= 50` (bonus) | non | +0 |
| `company = "Bob"`, longueur 3, NOT > 3 | non | +0 |
| **Score total** | | **0 / 100** |

**Résultat attendu**

- `qualified`: `false` (0 < 50)
- Branche empruntée : **FALSE** → message de rejet

---

## Test Case 3 — Charlie Test (cas limite, score exactement 50)

**Input**

| Champ | Valeur |
|---|---|
| firstName | Charlie |
| lastName | Test |
| email | charlie@corp.fr |
| company | Corp |
| employees | 5 |

**Calcul du score**

| Règle | Résultat | Points |
|---|---|---|
| Domaine `corp.fr` — pas webmail | oui | +30 |
| `employees = 5 >= 10` | non | +0 |
| `employees = 5 >= 50` (bonus) | non | +0 |
| `company = "Corp"`, longueur 4 > 3 | oui | +20 |
| **Score total** | | **50 / 100** |

**Résultat attendu**

- `qualified`: `true` (50 >= 50, seuil inclusif)
- Branche empruntée : **TRUE** → notification Discord + création entrée Notion

> Ce cas valide que le seuil de qualification est bien **inclusif** : un score de exactement 50 doit qualifier le prospect.
