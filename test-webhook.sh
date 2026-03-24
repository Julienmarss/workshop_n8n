#!/bin/bash

# TRUE branch — qualified prospect: professional email, company with 45 employees
# Expected: triggers the TRUE branch of the IF node (qualifies the lead)
curl -X POST http://localhost:5678/webhook-test/prospects \
  -H 'Content-Type: application/json' \
  -d '{"firstName":"Alice","lastName":"Martin","email":"alice@startup.io","company":"TechStartup","employees":45}'

echo ""

# FALSE branch — not qualified: gmail address, tiny company with 2 employees
# Expected: triggers the FALSE branch of the IF node (rejects the lead)
curl -X POST http://localhost:5678/webhook-test/prospects \
  -H 'Content-Type: application/json' \
  -d '{"firstName":"Bob","lastName":"Dupont","email":"bob@gmail.com","company":"Bob","employees":2}'
