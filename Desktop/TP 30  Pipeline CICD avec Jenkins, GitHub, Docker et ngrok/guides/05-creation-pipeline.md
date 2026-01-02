# Guide de Création et Configuration du Pipeline Jenkins

## Partie D - Création d'un Pipeline Jenkins pour CI/CD

### Objectif
Créer un job Pipeline Jenkins qui automatise le build, les tests, la création d'image Docker et le déploiement de l'application Spring Boot.

### Tâche 7 : Créer un nouveau job Pipeline

1. **Accéder à Jenkins**
   - Ouvrir `http://localhost:8080` dans votre navigateur
   - Connectez-vous avec votre compte admin

2. **Créer un nouveau job**
   - Sur le Dashboard Jenkins, cliquer sur "New Item"
   - Entrer un nom pour le job, par exemple : `my-project-spring-boot`
   - Choisir le type : "Pipeline"
   - Cliquer sur "OK"

3. **Configuration de base du job**
   - **Description** : "CI/CD Pipeline pour Spring Boot + Docker"
   - Garder les autres options par défaut pour le moment

### Tâche 8 : Configurer le job Pipeline en détail

#### Section General

1. **Description**
   ```
   Pipeline CI/CD pour application Spring Boot
   - Build Maven automatique
   - Création d'image Docker
   - Déploiement conteneurisé
   - Déclenchement automatique via webhook GitHub
   ```

2. **GitHub project (optionnel)**
   - Cocher "GitHub project"
   - **Project url** : `https://github.com/VOTRE_USERNAME/VOTRE_REPO.git`
   - Cela aide Jenkins à créer des liens vers GitHub

#### Section Build Triggers

1. **Configuration du trigger GitHub**
   - Cocher "GitHub hook trigger for GITScm polling"
   - Cela permet à Jenkins d'écouter les webhooks GitHub

2. **Autres triggers optionnels**
   - "Build periodically" : pour des builds planifiés
   - "Poll SCM" : pour vérifier régulièrement les changements

#### Section Pipeline

1. **Choisir le type de pipeline**
   - Sélectionner "Pipeline script"
   - Coller le script ci-dessous dans la zone de texte

### Script du Pipeline Jenkins

```groovy
pipeline {
    agent any
    tools {
        maven 'maven'  // Doit correspondre au nom configuré dans Jenkins Tools
    }

    environment {
        // Variables d'environnement réutilisables
        DOCKER_IMAGE_NAME = 'votre-username/pos'  // Remplacer par votre nom d'utilisateur
        CONTAINER_NAME = 'test-pos'
        APP_PORT = '8585'  // Port hôte
        DOCKER_PORT = '8282'  // Port conteneur
    }

    stages {
        stage('Git Clone') {
            steps {
                script {
                    // Nettoyer le workspace avant le clone
                    cleanWs()
                    
                    // Cloner le dépôt
                    checkout([$class: 'GitSCM',
                        branches: [[name: 'main']],  // ou 'master' selon votre branche
                        userRemoteConfigs: [[
                            url: 'https://github.com/VOTRE_USERNAME/VOTRE_REPO.git',
                            credentialsId: ''  // Ajouter si dépôt privé
                        ]]
                    ])
                    
                    echo "Code cloné avec succès depuis GitHub"
                }
            }
        }

        stage('Build & Test') {
            steps {
                script {
                    // Si le projet est dans un sous-dossier, décommentez :
                    // dir('NOM_SOUS_DOSSIER') {
                        bat 'mvn clean install'
                    // }
                    
                    echo "Build Maven terminé avec succès"
                }
            }
            post {
                success {
                    echo "Tests unitaires passés avec succès"
                }
                failure {
                    echo "Échec des tests unitaires"
                    error "Arrêt du pipeline dû à l'échec des tests"
                }
            }
        }

        stage('Create Docker Image') {
            steps {
                script {
                    // Vérifier que le JAR a été généré
                    bat 'dir target\\*.jar'
                    
                    // Construire l'image Docker
                    bat "docker build -t ${DOCKER_IMAGE_NAME} ."
                    
                    echo "Image Docker créée : ${DOCKER_IMAGE_NAME}"
                }
            }
        }

        stage('Deploy Docker Container') {
            steps {
                script {
                    // Arrêter et supprimer le conteneur existant
                    bat "docker rm -f ${CONTAINER_NAME} || echo \"Conteneur ${CONTAINER_NAME} non trouvé\""
                    
                    // Lancer le nouveau conteneur
                    bat "docker run --name ${CONTAINER_NAME} -d -p ${APP_PORT}:${DOCKER_PORT} ${DOCKER_IMAGE_NAME}"
                    
                    echo "Conteneur ${CONTAINER_NAME} démarré sur le port ${APP_PORT}"
                }
            }
        }

        stage('Health Check') {
            steps {
                script {
                    // Attendre que l'application démarre
                    sleep(time: 30, unit: 'SECONDS')
                    
                    // Vérifier que le conteneur est en cours d'exécution
                    bat "docker ps --filter name=${CONTAINER_NAME}"
                    
                    // Tester l'endpoint de santé (si disponible)
                    // bat "curl -f http://localhost:${APP_PORT}/actuator/health || echo \"Health check endpoint non disponible\""
                    
                    echo "Application déployée et accessible sur http://localhost:${APP_PORT}"
                }
            }
        }
    }

    post {
        always {
            // Nettoyer le workspace
            cleanWs()
            
            // Afficher les informations de déploiement
            echo "Pipeline terminé"
            echo "Application accessible sur : http://localhost:${APP_PORT}"
        }
        success {
            echo "✅ Pipeline CI/CD exécuté avec succès"
            // Envoyer une notification (optionnel)
            // slackSend(color: 'good', message: "Pipeline réussi pour ${env.JOB_NAME} #${env.BUILD_NUMBER}")
        }
        failure {
            echo "❌ Échec du pipeline"
            // Afficher les logs pour le débogage
            // Envoyer une notification d'échec (optionnel)
            // slackSend(color: 'danger', message: "Pipeline échoué pour ${env.JOB_NAME} #${env.BUILD_NUMBER}")
        }
    }
}
```

## Configuration avancée du Pipeline

### Gestion des erreurs

1. **Timeout pour les étapes longues**
```groovy
stage('Build & Test') {
    steps {
        timeout(time: 10, unit: 'MINUTES') {
            bat 'mvn clean install'
        }
    }
}
```

2. **Retry pour les étapes réseau**
```groovy
stage('Git Clone') {
    steps {
        retry(3) {
            checkout([$class: 'GitSCM', ...])
        }
    }
}
```

### Variables et paramètres

1. **Paramètres du build**
```groovy
parameters {
    string(name: 'BRANCH', defaultValue: 'main', description: 'Branche Git à builder')
    choice(name: 'ENVIRONMENT', choices: ['dev', 'staging', 'prod'], description: 'Environnement cible')
}
```

2. **Utilisation des paramètres**
```groovy
stage('Git Clone') {
    steps {
        checkout([$class: 'GitSCM',
            branches: [[name: params.BRANCH]],
            ...
        ])
    }
}
```

## Étape 9 : Sauvegarder et tester

1. **Sauvegarder la configuration**
   - Cliquer sur "Save" en bas de la page
   - Jenkins affiche la page du projet

2. **Vérifier la configuration**
   - Cliquer sur "Configure" pour vérifier que tout est bien sauvegardé
   - Vérifier le script du pipeline

3. **Lancer un build manuel**
   - Revenir à la page du projet
   - Cliquer sur "Build Now"
   - Attendre la fin du pipeline

## Étape 10 : Analyser les résultats

### Stage View

1. **Vue d'ensemble**
   - La "Stage View" montre toutes les étapes avec leur statut
   - Vert : succès
   - Rouge : échec
   - Jaune : en cours

2. **Logs détaillés**
   - Cliquer sur chaque étape pour voir les logs
   - Les erreurs sont clairement indiquées

### Console Output

1. **Analyse complète**
   - Cliquer sur le numéro du build
   - Cliquer sur "Console Output"
   - Analysez les logs pour identifier les problèmes

## Dépannage du Pipeline

### Problèmes courants

1. **Maven non trouvé**
   - Vérifiez que le nom `maven` correspond à celui configuré dans Tools
   - Redémarrez Jenkins après la configuration Maven

2. **Échec du Git Clone**
   - Vérifiez l'URL du dépôt
   - Vérifiez les permissions (dépôt privé nécessite des credentials)

3. **Docker build échoue**
   - Vérifiez que Docker Desktop est en cours d'exécution
   - Vérifiez que le Dockerfile est présent à la racine
   - Vérifiez que le JAR est bien généré dans `target/`

4. **Port déjà utilisé**
   - Modifiez le port dans la configuration
   - Arrêtez manuellement le conteneur existant

### Scripts de dépannage

1. **Script de nettoyage**
```bash
# cleanup.bat
docker stop test-pos
docker rm test-pos
docker rmi votre-username/pos
```

2. **Vérification post-build**
```bash
# check-deployment.bat
docker ps
docker logs test-pos
curl http://localhost:8585
```

## Bonnes pratiques

### Sécurité

1. **Credentials**
   - Ne jamais mettre de mots de passe dans le script
   - Utiliser les credentials Jenkins pour les dépôts privés
   - Utiliser les secrets pour les tokens

2. **Isolation**
   - Utiliser des agents Docker isolés
   - Limiter les permissions du conteneur Jenkins

### Performance

1. **Parallélisation**
```groovy
parallel {
    stage('Unit Tests') {
        steps { bat 'mvn test' }
    }
    stage('Integration Tests') {
        steps { bat 'mvn verify' }
    }
}
```

2. **Cache Maven**
```groovy
stage('Build & Test') {
    steps {
        // Utiliser un cache local Maven
        bat 'mvn -Dmaven.repo.local=C:\\maven-repo clean install'
    }
}
```

### Monitoring

1. **Métriques**
   - Activer les métriques de build
   - Surveiller la durée des builds
   - Configurer des alertes pour les échecs répétés

2. **Notifications**
   - Configuration email/Slack pour les échecs
   - Rapports de build réguliers

## Prochaines étapes

Après avoir créé et testé votre pipeline :

1. [ ] Lancer plusieurs builds manuels pour vérifier la stabilité
2. [ ] Configurer le déclenchement automatique via webhook GitHub
3. [ ] Optimiser le pipeline pour de meilleures performances
4. [ ] Ajouter des étapes de qualité (tests de sécurité, analyse de code)
5. [ ] Configurer des environnements multiples (dev, staging, prod)

Votre pipeline Jenkins est maintenant prêt pour l'intégration avec GitHub et ngrok !
