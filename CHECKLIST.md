# Checklist Workshop 09 — n8n Qualification Prospects

## Critères de validation

- [ ] n8n démarre correctement sur http://localhost:5678
- [ ] Le webhook reçoit les données POST sur `/prospects`
- [ ] Le node Set normalise les données (`fullName`, `email`, `company`, `employees`, `domain`)
- [ ] Le node Code calcule le score et le booléen `qualified`
- [ ] Le node IF branche correctement selon `qualified`
- [ ] Discord reçoit le message de notification pour les prospects qualifiés
- [ ] Notion crée une entrée dans la base de données pour les prospects qualifiés
- [ ] Le message de refus est généré pour les prospects non qualifiés
- [ ] Les deux branches s'exécutent sans erreur en mode test

## Cas de test

| Prospect | Score attendu | Branche |
|---|---|---|
| Alice Martin (TechStartup, 45 emp, startup.io) | 80/100 | TRUE (qualifié) |
| Bob Dupont (Bob, 2 emp, gmail.com) | 0/100 | FALSE (refusé) |
| Charlie Test (Corp, 10 emp, techcorp.fr) | 50/100 | TRUE (seuil exact) |
