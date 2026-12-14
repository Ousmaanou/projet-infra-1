#!/usr/bin/env bash
# Script d'amorçage : crée et sécurise les 3 buckets S3 du state Terraform.
# À lancer une seule fois, avant le premier terraform init.
set -euo pipefail

REGION="us-east-1"
PREFIX="heh-tfstate"
SUFFIX="${SUFFIX:--ousma}"     # "heh-tfstate-<env>" était déjà pris : suffixe "-ousma"
ENVS=("dev" "staging" "prod")

for ENV in "${ENVS[@]}"; do
  BUCKET="${PREFIX}-${ENV}${SUFFIX}"
  echo "=== ${BUCKET}"

  # 1. Création (seulement s'il n'existe pas déjà dans notre compte)
  if aws s3api head-bucket --bucket "$BUCKET" 2>/dev/null; then
    echo "    existe déjà dans ce compte"
  else
    aws s3api create-bucket --bucket "$BUCKET" --region "$REGION" > /dev/null
    echo "    créé"
  fi

  # 2. Bloquer tout accès public
  aws s3api put-public-access-block --bucket "$BUCKET" \
    --public-access-block-configuration \
    BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true

  # 3. Versioning : garder l'historique de chaque version du state
  aws s3api put-bucket-versioning --bucket "$BUCKET" \
    --versioning-configuration Status=Enabled

  # 4. Chiffrement par défaut des objets (AES-256)
  aws s3api put-bucket-encryption --bucket "$BUCKET" \
    --server-side-encryption-configuration \
    '{"Rules":[{"ApplyServerSideEncryptionByDefault":{"SSEAlgorithm":"AES256"}}]}'

  echo "    sécurisé : accès public bloqué, versioning, chiffrement"
done

echo "Terminé."
