# TP 30 : Pipeline CI/CD avec Jenkins, GitHub, Docker et ngrok

## 🎯 Overview
Ce TP met en place un pipeline CI/CD complet pour un projet Spring Boot en utilisant Jenkins, Docker, GitHub et ngrok.

## 🏗️ Architecture du Pipeline
```
GitHub Push → Webhook → Jenkins → Build Maven → Image Docker → Conteneur Déployé
```

## 📋 Objectifs Pédagogiques
- Comprendre la différence entre CI (Intégration Continue) et CD (Livraison/Déploiement Continu)
- Installer et configurer Jenkins sur Windows
- Configurer Maven dans Jenkins
- Créer un Pipeline Jenkins pour un projet Spring Boot + Docker
- Exposer Jenkins local avec ngrok
- Mettre en place un webhook GitHub pour déclenchement automatique

## 🔧 Prérequis
- Windows 10/11
- Java JDK (17 ou 21) installé
- Git installé
- Docker Desktop installé et démarré
- Compte GitHub
- Accès Internet

## 📁 Structure du Projet

```
TP-30-Pipeline-CICD/
├── README.md                           # Ce fichier
├── CHECKLIST.md                        # Checklist complète du TP
├── Jenkinsfile                         # Script pipeline Jenkins
├── Dockerfile                          # Configuration Docker
├── guides/                             # Guides détaillés
│   ├── 01-installation-jenkins.md      # Installation Jenkins
│   ├── 02-configuration-maven.md       # Configuration Maven
│   ├── 03-preparation-projet.md        # Préparation projet Spring Boot
│   ├── 04-ngrok-webhooks.md            # Configuration ngrok et webhooks
│   ├── 05-creation-pipeline.md         # Création pipeline Jenkins
│   └── 06-depannage-verifications.md   # Dépannage complet
└── scripts/                            # Scripts utilitaires
    ├── verification.bat                 # Vérification prérequis
    ├── nettoyage.bat                    # Nettoyage environnement
    ├── start-ngrok.bat                  # Démarrage ngrok
    └── test-deploiement.bat            # Test déploiement
```

## 🚀 Démarrage Rapide

### 1. Vérification des prérequis
```bash
# Exécuter le script de vérification
scripts\verification.bat
```

### 2. Installation Jenkins
- Suivre le guide : [guides/01-installation-jenkins.md](guides/01-installation-jenkins.md)
- Accéder à : http://localhost:8080

### 3. Configuration Maven
- Suivre le guide : [guides/02-configuration-maven.md](guides/02-configuration-maven.md)

### 4. Préparation du projet
```bash
# Cloner le projet de base
git clone https://github.com/lachgar/jenkins.git
cd jenkins

# Tester localement
mvn clean install

# Créer votre dépôt GitHub personnel et pousser le code
```

### 5. Configuration du pipeline
- Créer un job Pipeline dans Jenkins
- Utiliser le [Jenkinsfile](Jenkinsfile) fourni
- Adapter les URLs et noms d'utilisateur

### 6. Configuration ngrok et webhooks
- Démarrer ngrok : `ngrok http 8080`
- Configurer le webhook GitHub
- Tester le déclenchement automatique

## 📖 Guides Détaillés

### 📚 [Partie A - Installation Jenkins](guides/01-installation-jenkins.md)
Installation et configuration initiale de Jenkins sur Windows.

### 📚 [Partie B - Configuration Maven](guides/02-configuration-maven.md)
Configuration de Maven comme outil global dans Jenkins.

### 📚 [Partie C - Préparation Projet](guides/03-preparation-projet.md)
Clonage, test local et configuration GitHub du projet Spring Boot.

### 📚 [Partie D - Création Pipeline](guides/05-creation-pipeline.md)
Création et configuration complète du pipeline Jenkins.

### 📚 [Partie E - ngrok & Webhooks](guides/04-ngrok-webhooks.md)
Configuration de ngrok et des webhooks GitHub pour déclenchement automatique.

### 📚 [Partie F - Dépannage](guides/06-depannage-verifications.md)
Guide complet de dépannage et vérifications.

## 🔧 Scripts Utilitaires

### 📋 [CHECKLIST.md](CHECKLIST.md)
Checklist complète pour suivre votre progression dans le TP.

### 🛠️ Scripts disponibles
```bash
# Vérification de tous les prérequis
scripts\verification.bat

# Nettoyage complet de l'environnement
scripts\nettoyage.bat

# Démarrage de ngrok pour Jenkins
scripts\start-ngrok.bat

# Test du déploiement final
scripts\test-deploiement.bat
```

## 📄 Fichiers de Configuration

### Jenkinsfile
Script de pipeline Jenkins pour le CI/CD :

```groovy
pipeline {
    agent any
    tools {
        maven 'maven'
    }

    stages {
        stage('Git Clone') {
            steps {
                script {
                    checkout([$class: 'GitSCM',
                        branches: [[name: 'main']],
                        userRemoteConfigs: [[url: 'https://github.com/lachgar/jenkins.git']]
                    ])
                }
            }
        }

        stage('Build') {
            steps {
                bat 'mvn clean install'
            }
        }

        stage('Create Docker Image') {
            steps {
                bat 'docker build -t lachgar/pos .'
            }
        }

        stage('Run') {
            steps {
                script {
                    bat "docker run --name test-pos -d -p 8585:8282 lachgar/pos"
                }
            }
        }
    }
}
```

### Dockerfile
Fichier de configuration Docker pour l'application Spring Boot :

```dockerfile
FROM openjdk:17-jdk-slim
COPY target/*.jar app.jar
EXPOSE 8282
ENTRYPOINT ["java", "-jar", "/app.jar"]
```

## 💻 Commandes Utiles

### ngrok
```bash
# Configurer l'authtoken
ngrok config add-authtoken <VOTRE_TOKEN>

# Créer un tunnel vers Jenkins
ngrok http 8080

# Vérifier la configuration
ngrok config check
```

### Docker
```bash
# Nettoyer les conteneurs existants
docker rm -f test-pos

# Voir les conteneurs en cours
docker ps

# Voir les images Docker
docker images

# Voir les logs d'un conteneur
docker logs test-pos
```

### Maven
```bash
# Compiler et tester le projet
mvn clean install

# Si le projet est dans un sous-dossier
cd POV-JAVA
mvn clean install

# Lancer l'application
mvn spring-boot:run
```

### Git
```bash
# Cloner le projet
git clone https://github.com/lachgar/jenkins.git

# Configurer le remote pour votre dépôt
git remote set-url origin https://github.com/VOTRE_USERNAME/VOTRE_REPO.git

# Pousser le code
git add .
git commit -m "Votre message"
git push origin main
```

## 🔗 Configuration GitHub Webhook

### Paramètres du webhook
- **Payload URL**: `https://<URL_NGROK>/github-webhook/`
- **Content type**: `application/json`
- **Events**: "Just the push event"
- **Active**: coché

### Vérification
- Statut HTTP doit être 200 (vert)
- Recent Deliveries doit montrer les appels réussis

## 🎯 Résultat Attendu

À la fin de ce TP, vous aurez :

✅ **Un pipeline CI/CD fonctionnel** qui se déclenche automatiquement  
✅ **Une application Spring Boot** qui se build et se déploie automatiquement  
✅ **Une compréhension complète** de CI/CD avec Jenkins, Docker, GitHub et ngrok  
✅ **Une configuration réutilisable** pour d'autres projets  

## 🚨 Dépannage Rapide

### Problèmes courants
1. **Jenkins "Please wait"**: Attendre la fin de l'initialisation (10-15 min)
2. **Docker run échoue**: Nettoyer avec `docker rm -f test-pos`
3. **Webhook ne fonctionne pas**: Vérifier l'URL ngrok et les logs GitHub
4. **Maven non trouvé**: Vérifier le nom dans Tools → Maven installations

### Scripts de dépannage
```bash
# Nettoyage complet
scripts\nettoyage.bat

# Test du déploiement
scripts\test-deploiement.bat

# Vérification complète
scripts\verification.bat
```

## 📊 Monitoring et Maintenance

### Quotidien
- [ ] Vérifier que Jenkins est accessible
- [ ] Vérifier que ngrok est actif
- [ ] Vérifier les derniers builds

### Hebdomadaire
- [ ] Nettoyer les anciennes images Docker
- [ ] Vérifier l'espace disque
- [ ] Mettre à jour les plugins Jenkins

## 🔍 Points Clés à Retenir

- **CI (Continuous Integration)**: Build et tests automatiques à chaque push
- **CD (Continuous Deployment)**: Déploiement automatique après build réussi
- **Webhooks**: Mécanisme de déclenchement automatique
- **ngrok**: Exposition de services locaux à Internet
- **Docker**: Conteneurisation et déploiement cohérent

## 📞 Support et Ressources

### Documentation officielle
- [Jenkins Documentation](https://jenkins.io/doc/)
- [Docker Documentation](https://docs.docker.com/)
- [ngrok Documentation](https://ngrok.com/docs)
- [GitHub Webhooks](https://docs.github.com/en/developers/webhooks-and-webhooks)

### Guides communautaires
- [Jenkins Best Practices](https://.jenkins.io/doc/book/pipeline/)
- [Docker Best Practices](https://docs.docker.com/develop/dev-best-practices/)
- [GitHub Actions vs Jenkins](https://docs.github.com/en/actions/guides)

---

## 🎉 Félicitations !

Vous avez maintenant mis en place un pipeline CI/CD moderne et complet. Ce TP vous a permis d'acquérir des compétences essentielles en DevOps :

🔧 **Infrastructure as Code** avec Jenkins Pipeline  
🐳 **Conteneurisation** avec Docker  
🔄 **Automatisation** avec Webhooks GitHub  
🌐 **Exposition sécurisée** avec ngrok  

Continuez à explorer et à améliorer votre pipeline !

---

**Dernière mise à jour :** 2025-01-02  
**Version :** 1.0
