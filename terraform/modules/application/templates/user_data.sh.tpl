#!/bin/bash
# Script de démarrage de l'instance (exécuté une seule fois, au premier démarrage)

# 1. Installer Nginx
dnf install -y nginx

# 2. Créer la page d'accueil
cat > /usr/share/nginx/html/index.html <<EOF
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <title>${project} - ${env}</title>
</head>
<body style="font-family: sans-serif; text-align: center; margin-top: 80px;">
  <h1>${project} - ${env}</h1>
  <p>Serveur Nginx déployé avec Terraform</p>
</body>
</html>
EOF

# 3. Démarrer Nginx, et le relancer automatiquement après un redémarrage
systemctl enable --now nginx