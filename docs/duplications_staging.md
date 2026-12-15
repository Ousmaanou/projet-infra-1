# Ce que j'ai du dupliquer ou changer pour ajouter staging

Mes workflows sont "statiques" : les chemins et les jobs sont ecrits a la main. Pour ajouter staging, j'ai du :

## Terraform
- Copier les dossiers `terraform/environments/dev/network` et `dev/application` vers `staging/` (backend.tf, main.tf, variables.tf, outputs.tf, terraform.tfvars, .terraform.lock.hcl).
- Changer a la main le bucket dans les 2 `backend.tf` (heh-tfstate-staging-ousma).
- Changer les valeurs dans les 2 `terraform.tfvars` (env, CIDR 10.20.0.0/16, sous-reseaux, t3.small, bucket).
- La logique des ressources n'est pas dupliquee : le VPC vient du module officiel, l'EC2 et le security group de mon module `modules/application`.

## CI (ci.yml)
- Ajouter une 2e dimension a la matrice : `env: [dev, staging]`.
- Changer le chemin du dossier et le nom du bucket pour qu'ils dependent de `matrix.env`.
- Le job alls-green n'a pas change, donc la protection de main non plus.

## CD (deploy.yml)
- Copier-coller les 2 jobs de dev (network + application) pour en faire 2 jobs staging, environ 150 lignes en plus.
- Dans chaque job copie : changer le nom, `ENVIRONNEMENT`, le `working-directory`, le nom et le chemin de l'artefact, et le `needs`.
- Pas de matrice possible ici, car l'ordre compte (network puis application, dev puis staging).

## Le probleme
A chaque nouvel environnement (prod a la fiche 5), il faut encore tout recopier. Si je corrige une step, je dois la corriger dans chaque job. C'est la limite que la fiche 5 doit regler avec des workflows dynamiques.
