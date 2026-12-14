# projet-infra-1

Mon projet individuel du cours d'Infrastructures programmables (HEH).

Le but : créer une infrastructure AWS avec du code (Terraform),
et automatiser les vérifications et le déploiement avec GitHub Actions.

## Les 3 environnements

Le code est le même pour les 3. Seules les valeurs changent.

| | dev | staging | prod |
|---|---|---|---|
| Réseau (vpc_cidr) | 10.10.0.0/16 | 10.20.0.0/16 | 10.30.0.0/16 |
| Taille de l'EC2 | t3.micro | t3.small | t3.medium |
| NAT Gateway | 1 | 1 | 1 par zone |
| Bucket du state | heh-tfstate-dev-ousma | heh-tfstate-staging-ousma | heh-tfstate-prod-ousma |

## Les buckets du state

J'ai voulu créer les buckets avec les noms demandés (`heh-tfstate-dev`, etc.),
mais AWS m'a répondu que ces noms étaient déjà pris.
Un nom de bucket doit être unique dans le monde entier.
J'ai donc ajouté `-ousma` à la fin, et j'utilise ces noms partout dans le projet.

Pour les créer (une seule fois, avant le premier `terraform init`) :

    ./scripts/create_bucket.sh

Le script crée les 3 buckets et les protège :
- personne ne peut y accéder depuis Internet ;
- chaque version du state est gardée (versioning) ;
- les fichiers sont chiffrés.

On peut le relancer sans problème : il ne recrée pas ce qui existe déjà.

## Comment je travaille

- Je ne travaille jamais directement sur `main` : je crée une branche,
  je fais mes commits, puis j'ouvre une Pull Request (GitHub Flow).
- Le `.gitignore` empêche d'envoyer le state, le dossier `.terraform` et mes identifiants sur GitHub.
- Mon utilisation de l'IA est notée dans [docs/journal_ia.md](docs/journal_ia.md).
