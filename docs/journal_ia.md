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

## Fiche 2 : Terraform (network + application)

**Comment j'ai utilisé l'IA :** Claude est un outil de soutien, il ne fait pas le travail à ma place. Je m'en sers pour comprendre ce que je fais. Le prof a autorisé que l'IA génère le code, à condition que je le comprenne. Donc pour chaque fichier, je me suis fait expliquer chaque ligne : à quoi elle sert et ce qui se passe si on l'enlève. Les commandes (init, plan, apply, destroy), c'est moi qui les ai lancées, et j'ai vérifié les résultats moi-même.

| Ce que j'ai demandé | Ce que l'IA m'a donné | Ce que j'ai vérifié / compris |
|---|---|---|
| Expliquer Terraform depuis zéro (provider, ressource, module, variable, state) | Des explications simples avec des exemples, en s'appuyant sur le cours | Je sais expliquer chaque mot et le rôle du state dans S3 |
| Le backend S3 et pourquoi 2 composants (network / application) | Le fichier backend.tf, et pourquoi on sépare les states | Deux states séparés : je peux détruire l'application sans toucher au réseau |
| Le composant network avec le module VPC officiel | main.tf, variables.tf, terraform.tfvars, outputs.tf | plan = 19 ressources, apply OK, puis destroy |
| Le module application (Security Group + EC2 Nginx) | Le module + le template user_data | Port 80 seulement, pas de SSH, IMDSv2 ; la page « heh - dev » s'affiche |
| Relier application et network avec terraform_remote_state | Le data source qui lit les outputs du network dans S3 | Le subnet_id dans le plan était le même que l'output du network |

## Fiche 3 : Intégration continue (GitHub Actions)

**Comment j'ai utilisé l'IA :** comme pour les fiches d'avant, Claude est un outil de soutien. On a travaillé ensemble, étape par étape, pour que je comprenne ce que je fais. D'abord la théorie (pipeline, workflow, job, step, matrice, needs, always), avec des schémas. Ensuite le workflow, construit bloc par bloc dans l'ordre de la fiche : Claude me proposait le bloc et m'expliquait chaque ligne, puis c'est moi qui l'ajoutais, qui faisais le push, qui lisais les résultats dans GitHub Actions et qui décidais quoi faire en cas d'erreur. Je n'ai jamais envoyé mes clés AWS, ma clé Infracost ni mes secrets GitHub : seulement des messages d'erreur.

| Ce que j'ai demandé | Ce que l'IA m'a apporté | Ce que j'ai fait / compris |
|---|---|---|
| Comprendre GitHub Actions (workflow, job, step, matrice, needs, always) | Des explications simples avec le cours et des schémas du pipeline | Je sais expliquer : les jobs de la matrice tournent en parallèle, les steps dans l'ordre, alls-green attend les deux |
| Les secrets GitHub et la clé Infracost | Où trouver les valeurs, comment créer les secrets | J'ai créé les 4 secrets moi-même, je sais qu'il faut mettre à jour les clés AWS à chaque session du lab |
| Construire le workflow (12 étapes de la fiche) | Les blocs du workflow, un par un, avec l'explication de chaque ligne | J'ai poussé chaque étape et vérifié le résultat de chaque run (#1 à #8) |
| Le plan de l'application qui échouait ("Unsupported attribute") | L'explication : le state du network est vide car le network n'est pas déployé, et 2 solutions possibles | J'ai choisi le plan conditionnel : la CI vérifie dans S3 si le network est déployé, sinon le plan application est sauté |
| Les 8 alertes Checkov | L'explication de chaque règle et de son risque | J'ai décidé : 3 corrections (sortie limitée à 80/443, disque chiffré, EBS optimized) et 5 justifications écrites dans le code avec checkov:skip |
| Un check Infracost rouge en double | L'explication : c'était l'application GitHub d'Infracost, pas mon workflow | J'ai désinstallé l'application, Infracost tourne uniquement dans mon workflow |
