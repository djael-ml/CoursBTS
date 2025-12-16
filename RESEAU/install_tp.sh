#!/bin/bash

# ==========================================
# Script d'installation GLPI 10.0.22
# Basé sur tes notes de cours (Corrigé et Automatisé)
# ==========================================

# Vérification root
if [ "$EUID" -ne 0 ]; then 
  echo "❌ Lance ce script en root (sudo su)."
  exit 1
fi

echo "🚀 Démarrage de l'installation (Séance 2)..."

# --- 1. MISE A JOUR ET OUTILS SYSTEME ---
# Tes notes: apt-distrib upgrade (Corrigé en dist-upgrade)
# Tes notes: apt install open-vm-tools
echo "📦 Mise à jour du système..."
apt-get update
apt-get upgrade -y
apt-get dist-upgrade -y

echo "🛠️ Installation des outils système..."
apt-get install -y open-vm-tools wget curl perl unzip

# --- 2. INSTALLATION LAMP (Apache, MariaDB, PHP) ---
echo "Build du serveur LAMP..."
# Tes notes: sudo apt-get install apache2 php
# Tes notes: sudo apt-get install mariadb-server
apt-get install -y apache2 mariadb-server

# Installation de PHP et de TOUS les modules demandés dans ton cours
# J'ai fusionné tes deux lignes d'install php pour que ce soit propre
# Note: php-xmlrpc est souvent obsolète sur les Debian récentes, je l'inclus mais s'il échoue le script continue.
echo "🐘 Installation de PHP et ses modules..."
apt-get install -y php php-imap php-ldap php-curl php-xmlrpc php-gd php-mysql php-cas php-xml php-intl php-mbstring php-zip php-bz2 php-simplexml

# Nettoyage de l'index par défaut apache (Tes notes)
rm /var/www/html/index.html 2>/dev/null

# --- 3. CONFIGURATION DE LA BASE DE DONNEES (Séance 3/4 prépa) ---
echo "🗄️ Création de la Base de Données..."
# Démarrage du service
systemctl start mariadb
systemctl enable mariadb

# Exécution des commandes SQL de ton cours
# CREATE DATABASE glpi;
# CREATE USER "glpiadmin"@"localhost" IDENTIFIED BY "Respons11";
# GRANT ALL PRIVILEGES...
mysql -u root -e "CREATE DATABASE IF NOT EXISTS glpi;"
mysql -u root -e "CREATE USER IF NOT EXISTS 'glpiadmin'@'localhost' IDENTIFIED BY 'Respons11';"
mysql -u root -e "GRANT ALL PRIVILEGES ON glpi.* TO 'glpiadmin'@'localhost';"
mysql -u root -e "FLUSH PRIVILEGES;"

echo "✅ Base de données 'glpi' créée. User: 'glpiadmin' / Pass: 'Respons11'"

# --- 4. TELECHARGEMENT GLPI ---
echo "📥 Téléchargement de GLPI 10.0.22..."
cd /tmp
wget https://github.com/glpi-project/glpi/releases/download/10.0.22/glpi-10.0.22.tgz

# Extraction (Correction de ta typo 10.0.0.22 -> 10.0.22)
echo "📦 Extraction vers /var/www/html..."
tar -xzf glpi-10.0.22.tgz -C /var/www/html/

# --- 5. PERMISSIONS ET DROITS ---
echo "🔒 Application des permissions..."
# Tes notes: sudo chown -R www-data:www-data /var/www/html/glpi/
chown -R www-data:www-data /var/www/html/glpi/

# Tes notes: sudo chmod 775 glpi (appliqué récursivement pour éviter les soucis)
chmod -R 775 /var/www/html/glpi/

# --- 6. CONFIGURATION PHP (session.cookie_httponly) ---
# Tes notes mentionnent "MODULES OBLIGATOIR A ACTIVER DANS PHP.INI"
# Mais ne donnent pas la commande. Voici l'automatisation pour le faire :
echo "⚙️ Configuration de php.ini (Sécurité GLPI)..."
PHP_INI=$(php --ini | grep "Loaded Configuration File" | awk -F: '{print $2}' | xargs)

if [ -f "$PHP_INI" ]; then
    # Active session.cookie_httponly
    sed -i 's/;session.cookie_httponly =/session.cookie_httponly = on/' "$PHP_INI"
    # Augmente un peu la mémoire pour être tranquille
    sed -i 's/memory_limit = .*/memory_limit = 256M/' "$PHP_INI"
    echo "✅ PHP configuré."
fi

# --- 7. FIN ---
echo "🔄 Redémarrage Apache..."
systemctl restart apache2

echo "========================================================"
echo "🎉 INSTALLATION TERMINEE (Basée sur le TP)"
echo "========================================================"
echo "1. Va sur : http://127.0.0.1/glpi"
echo "2. Lors de l'installation, utilise ces infos :"
echo "   - Serveur SQL : localhost"
echo "   - Utilisateur : glpiadmin"
echo "   - Mot de passe : Respons11"
echo "   - Base de données : glpi"
echo "========================================================"
