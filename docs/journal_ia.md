# Journal d'usage de l'IA

J'utilise Claude comme un outil pour comprendre ce que je fais :
il m'explique les étapes et les commandes, et c'est moi qui les lance,
qui vérifie le résultat et qui dois pouvoir tout expliquer.

| Date et étape | Ce que j'ai demandé à l'IA | Ce que j'ai compris | Ce que j'ai vérifié ou changé moi-même |
|---|---|---|---|
| 14/12 — Fiche 1 | Qu'il m'explique chaque étape de la fiche avant de la faire | Pourquoi le state doit être dans S3 : pour que mon PC et GitHub Actions utilisent le même | J'ai suivi les étapes une par une et j'ai regardé le résultat de chaque commande |
| 14/12 — Fiche 1 | Comment fonctionne le GitHub Flow | On ne touche jamais à `main` : branche, commits, push, Pull Request, merge | J'ai créé ma branche `feature/fiche1-preparation` et je l'ai envoyée sur GitHub |
| 14/12 — Fiche 1 | Ce qu'il faut mettre dans le `.gitignore` | Le state et les identifiants ne doivent jamais aller sur GitHub. Le `.terraform.lock.hcl`, lui, doit y aller | Je l'ai testé avec un faux `test.tfstate` : git ne le voyait pas |
| 14/12 — Fiche 1 | Qu'il m'explique le script qui crée les buckets | `set -euo pipefail` arrête tout à la première erreur, et le script peut être relancé sans problème | J'ai lancé le script, puis j'ai vérifié chaque bucket avec `aws s3api` |
| 14/12 — Fiche 1 | Pourquoi j'avais l'erreur `BucketAlreadyExists` | Un nom de bucket doit être unique dans le monde | J'ai ajouté `-ousma` aux noms et je l'ai écrit dans le README |
| 14/12 — Fiche 1 | (Erreur de ma part) | J'ai envoyé une capture où on voyait mon numéro de compte AWS | Maintenant, je cache ces infos avant d'envoyer quoi que ce soit |
