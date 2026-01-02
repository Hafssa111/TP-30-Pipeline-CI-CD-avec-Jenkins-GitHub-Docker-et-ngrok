# Commandes Essentielles - TP 30 Pipeline CI/CD

## 📋 Table des Matières
1. [Vérification des Prérequis](#vérification-des-prérequis)
2. [Installation et Configuration](#installation-et-configuration)
3. [Git et GitHub](#git-et-github)
4. [Maven](#maven)
5. [Docker](#docker)
6. [Jenkins](#jenkins)
7. [ngrok](#ngrok)
8. [Dépannage](#dépannage)

## 🔍 Vérification des Prérequis

### Vérification rapide
```bash
# Exécuter le script complet
scripts\verification.bat

# Vérifications individuelles
java -version                    # Java
git --version                     # Git
docker --version                   # Docker
mvn --version                     # Maven
ngrok version                      # ngrok
curl http://localhost:8080         # Jenkins
```

### Configuration des variables d'environnement
```bash
# Vérifier JAVA_HOME
echo %JAVA_HOME%

# Vérifier PATH
echo %PATH%
```

## 🔧 Installation et Configuration

### Java
```bash
# Télécharger depuis : https://adoptium.net/
# Installer JDK 17 ou 21
# Configurer JAVA_HOME
# Ajouter au PATH
```

### Git
```bash
# Configuration utilisateur
git config --global user.name "Votre Nom"
git config --global user.email "votre@email.com"

# Vérification
git config --list
```

### Docker Desktop
```bash
# Télécharger depuis : https://www.docker.com/products/docker-desktop/
# Installation et démarrage
# Test
docker run hello-world
```

### Jenkins
```bash
# Télécharger depuis : https://www.jenkins.io/download/
# Installation Windows
# Accès : http://localhost:8080
```

### ngrok
```bash
# Télécharger depuis : https://ngrok.com/download
# Ajouter au PATH (optionnel)
# Configuration
ngrok config add-authtoken <VOTRE_TOKEN>
```

## 📚 Git et GitHub

### Opérations de base
```bash
# Cloner un dépôt
git clone https://github.com/lachgar/jenkins.git

# Vérifier l'état
git status

# Ajouter des fichiers
git add .
git add nom_fichier

# Commit
git commit -m "Message de commit"

# Pousser vers GitHub
git push origin main

# Pull depuis GitHub
git pull origin main
```

### Configuration des remotes
```bash
# Vérifier les remotes
git remote -v

# Changer l'URL du remote
git remote set-url origin https://github.com/VOTRE_USERNAME/VOTRE_REPO.git

# Ajouter un nouveau remote
git remote add personal https://github.com/VOTRE_USERNAME/VOTRE_REPO.git
```

### Branches
```bash
# Voir les branches
git branch

# Créer une branche
git branch nom-branche

# Changer de branche
git checkout nom-branche

# Fusionner
git merge nom-branche
```

## 🔨 Maven

### Build et tests
```bash
# Compiler et tester
mvn clean install

# Compiler sans tests
mvn clean install -DskipTests

# Nettoyer
mvn clean

# Package seulement
mvn package

# Lancer l'application
mvn spring-boot:run
```

### Options utiles
```bash
# Mode verbose
mvn clean install -X

# Forcer la mise à jour des dépendances
mvn clean install -U

# Spécifier le profil
mvn clean install -P dev

# Compiler un module spécifique
mvn clean install -pl module-name
```

### Informations
```bash
# Voir la version Maven
mvn --version

# Voir l'arborescence des dépendances
mvn dependency:tree

# Voir les plugins
mvn help:describe -Dplugin=compile
```

## 🐳 Docker

### Gestion des conteneurs
```bash
# Lister les conteneurs actifs
docker ps

# Lister tous les conteneurs
docker ps -a

# Démarrer un conteneur
docker start nom-conteneur

# Arrêter un conteneur
docker stop nom-conteneur

# Supprimer un conteneur
docker rm nom-conteneur

# Forcer la suppression
docker rm -f nom-conteneur

# Voir les logs
docker logs nom-conteneur
docker logs -f nom-conteneur  # suivi en temps réel
docker logs --tail 50 nom-conteneur  # 50 dernières lignes
```

### Gestion des images
```bash
# Lister les images
docker images

# Construire une image
docker build -t nom-image .
docker build -t nom-image:tag .

# Télécharger une image
docker pull nom-image

# Supprimer une image
docker rmi nom-image

# Forcer la suppression
docker rmi -f nom-image

# Nettoyer les images non utilisées
docker image prune
```

### Opérations spécifiques au TP
```bash
# Construire l'image Spring Boot
docker build -t votre-username/pos .

# Lancer le conteneur de test
docker run --name test-pos -d -p 8585:8282 votre-username/pos

# Nettoyer pour le TP
docker stop test-pos
docker rm test-pos
docker rmi votre-username/pos
```

### Réseau et ports
```bash
# Voir les ports utilisés
netstat -an | findstr :8080
netstat -an | findstr :8585

# Voir les réseaux Docker
docker network ls
```

## 🚀 Jenkins

### Accès et configuration
```bash
# URL locale
http://localhost:8080

# Configuration Maven (dans l'interface)
Manage Jenkins → Tools → Maven installations
```

### Commandes de service (Windows)
```bash
# Services Windows
services.msc

# Démarrer/arrêter Jenkins (en admin)
net start jenkins
net stop jenkins

# Redémarrer Jenkins
sc restart jenkins
```

### Logs Jenkins
```bash
# Chemin des logs Windows
C:\ProgramData\Jenkins\.jenkins\logs

# Logs récents
type "C:\ProgramData\Jenkins\.jenkins\logs\jenkins.log" | more
```

## 🌐 ngrok

### Configuration de base
```bash
# Configurer l'authtoken
ngrok config add-authtoken <VOTRE_TOKEN>

# Vérifier la configuration
ngrok config check

# Réinitialiser si nécessaire
ngrok config check --reset
```

### Création de tunnels
```bash
# Tunnel HTTP vers Jenkins
ngrok http 8080

# Tunnel HTTPS
ngrok http 8080 --subdomain=votre-domaine

# Tunnel TCP
ngrok tcp 22

# Lister les tunnels actifs
ngrok api list-tunnels
```

### Options avancées
```bash
# Spécifier un fichier de config
ngrok http 8080 --config ngrok.yml

# Lancer avec interface web
ngrok http 8080 --log=stdout

# Démontrer l'URL
ngrok http 8080 --log=stdout | findstr "Forwarding"
```

## 🚨 Dépannage

### Jenkins
```bash
# Problème de démarrage
# Vérifier le service Windows
services.msc

# Problème de port
netstat -an | findstr :8080

# Problème de permissions
# Lancer Jenkins en admin
```

### Maven
```bash
# Problème de dépendances
mvn clean install -U

# Problème de mémoire
mvn clean install -Dmaven.test.skip=true
set MAVEN_OPTS=-Xmx2g
mvn clean install
```

### Docker
```bash
# Problème de permission
# Démarrer Docker Desktop en admin

# Problème de port
docker rm -f test-pos

# Problème de build
docker system prune -a  # nettoyer tout
```

### ngrok
```bash
# Problème de connexion
ping ngrok.com

# Problème d'authtoken
ngrok config check --reset
ngrok config add-authtoken <NOUVEAU_TOKEN>

# Problème de port
# Vérifier que le port 8080 est libre
netstat -an | findstr :8080
```

### Webhook GitHub
```bash
# Test manuel du webhook
curl -X POST -H "Content-Type: application/json" \
  -d '{"zen":"test"}' \
  https://votre-url-ngrok/github-webhook/

# Vérification des logs Jenkins
# Dans l'interface Jenkins → Manage Jenkins → System Log
```

## 📝 Scripts du TP

### Utilisation
```bash
# Vérification complète
scripts\verification.bat

# Nettoyage environnement
scripts\nettoyage.bat

# Démarrage ngrok
scripts\start-ngrok.bat

# Test déploiement
scripts\test-deploiement.bat
```

### Scripts personnalisés
```bash
# Créer un backup du projet
robocopy . C:\backup-jenkins-projet /E /MIR

# Surveillance du pipeline
:loop
timeout /t 30
docker ps --filter name=test-pos
goto loop
```

## 🔧 Configuration Avancée

### Variables d'environnement Windows
```bash
# Ajout permanent (en admin)
setx JAVA_HOME "C:\Program Files\Java\jdk-17"
setx PATH "%PATH%;C:\ngrok"
```

### Configuration PowerShell
```powershell
# Profil PowerShell
notepad $PROFILE

# Ajouter au profil
function Invoke-DockerCleanup {
    docker stop $(docker ps -aq) 2>$null
    docker rm $(docker ps -aq) 2>$null
    docker rmi $(docker images -q) 2>$null
}
```

### Fichiers de configuration
```bash
# Maven settings.xml
%USERPROFILE%\.m2\settings.xml

# Docker daemon.json
%USERPROFILE%\.docker\daemon.json

# Git config
%USERPROFILE%\.gitconfig
```

---

**Note :** Ce document référence les scripts et fichiers de configuration inclus dans ce TP. Adapt
