# Guide de Préparation du Projet Spring Boot et GitHub

## Partie C - Préparation du projet Spring Boot

### Objectif
Cloner, tester le projet Spring Boot et le publier dans un dépôt GitHub personnel pour le pipeline CI/CD.

### Tâche 5 : Récupérer et tester le projet localement

1. **Cloner le dépôt de base**
   ```bash
   git clone https://github.com/lachgar/jenkins.git
   cd jenkins
   ```

2. **Explorer la structure du projet**
   ```bash
   # Lister les fichiers et dossiers
   dir
   
   # Vérifier la structure Maven typique :
   # - src/ (code source)
   # - pom.xml (configuration Maven)
   # - README.md (documentation)
   ```

3. **Tester le projet localement**
   ```bash
   # Compiler et exécuter les tests
   mvn clean install
   
   # Si le projet se trouve dans un sous-dossier (ex: POV-JAVA)
   cd POV-JAVA
   mvn clean install
   ```

4. **Vérifier le build**
   - Le message "BUILD SUCCESS" doit apparaître
   - Le fichier JAR doit être généré dans `target/`
   - Les tests doivent passer

### Tâche 6 : Publier le projet dans un dépôt GitHub personnel

1. **Créer un nouveau dépôt GitHub**
   - Connectez-vous à GitHub : https://github.com
   - Cliquez sur "+" → "New repository"
   - Nom du dépôt : `first-test-jenkins` (ou votre choix)
   - Description : "Projet pour TP Jenkins CI/CD"
   - Public ou Private (selon votre préférence)
   - NE PAS cocher "Add a README file" (nous avons déjà le code)
   - Cliquez sur "Create repository"

2. **Lier le dépôt local au nouveau dépôt GitHub**
   ```bash
   # Si vous n'avez pas cloné, commencez par :
   git clone https://github.com/lachgar/jenkins.git
   cd jenkins
   
   # Vérifier le remote actuel
   git remote -v
   
   # Changer l'URL du remote pour pointer vers votre dépôt
   git remote set-url origin https://github.com/VOTRE_USERNAME/first-test-jenkins.git
   
   # Ou ajouter un nouveau remote
   git remote add personal https://github.com/VOTRE_USERNAME/first-test-jenkins.git
   
   # Vérifier la nouvelle configuration
   git remote -v
   ```

3. **Pousser le code vers votre dépôt personnel**
   ```bash
   # Ajouter tous les fichiers
   git add .
   
   # Commit initial
   git commit -m "Initial commit - Spring Boot project for Jenkins CI/CD"
   
   # Pousser vers votre dépôt
   git push -u origin main
   
   # Si vous utilisez un autre remote
   git push -u personal main
   ```

4. **Vérifier sur GitHub**
   - Allez sur votre dépôt GitHub
   - Vérifiez que tous les fichiers sont présents
   - Vérifiez que le `pom.xml` et le code source sont bien là

## Configuration du projet pour Jenkins

### Vérifier la structure Maven

1. **Structure typique d'un projet Spring Boot**
   ```
   projet/
   ├── src/
   │   ├── main/
   │   │   ├── java/
   │   │   └── resources/
   │   └── test/
   │       └── java/
   ├── pom.xml
   └── README.md
   ```

2. **Vérifier le pom.xml**
   ```xml
   <!-- Vérifiez que le pom.xml contient : -->
   <parent>
       <groupId>org.springframework.boot</groupId>
       <artifactId>spring-boot-starter-parent</artifactId>
       <version>... votre version ...</version>
   </parent>
   
   <dependencies>
       <dependency>
           <groupId>org.springframework.boot</groupId>
           <artifactId>spring-boot-starter-web</artifactId>
       </dependency>
       <dependency>
           <groupId>org.springframework.boot</groupId>
           <artifactId>spring-boot-starter-test</artifactId>
           <scope>test</scope>
       </dependency>
   </dependencies>
   
   <build>
       <plugins>
           <plugin>
               <groupId>org.springframework.boot</groupId>
               <artifactId>spring-boot-maven-plugin</artifactId>
           </plugin>
       </plugins>
   </build>
   ```

### Adapter le projet pour Docker

1. **Vérifier le port de l'application**
   - Dans `application.properties` ou `application.yml`
   - Par défaut : `server.port=8080` ou similaire
   - Note : Dans notre Dockerfile, nous exposons le port 8282

2. **Créer ou vérifier le Dockerfile**
   - Le Dockerfile doit être à la racine du projet
   - Il doit copier le JAR depuis `target/`

### Tests locaux

1. **Lancer l'application localement**
   ```bash
   # Exécuter l'application Spring Boot
   mvn spring-boot:run
   
   # Tester l'application
   # Ouvrir http://localhost:8080 dans le navigateur
   ```

2. **Tester avec Docker (optionnel)**
   ```bash
   # Compiler d'abord
   mvn clean package -DskipTests
   
   # Construire l'image Docker
   docker build -t test-spring-boot .
   
   # Lancer le conteneur
   docker run -p 8282:8282 test-spring-boot
   
   # Tester
   # Ouvrir http://localhost:8282
   ```

## Préparation pour Jenkins

### Informations nécessaires pour le pipeline

1. **URL du dépôt GitHub** : `https://github.com/VOTRE_USERNAME/VOTRE_REPO.git`
2. **Branche principale** : `main` (ou `master` selon votre configuration)
3. **Structure du projet** : Notez si le projet est dans un sous-dossier

### Adaptation du Jenkinsfile

Modifiez le `Jenkinsfile` avec vos informations :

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
                        branches: [[name: 'main']],  // ou 'master'
                        userRemoteConfigs: [[url: 'https://github.com/VOTRE_USERNAME/VOTRE_REPO.git']]
                    ])
                }
            }
        }

        stage('Build') {
            steps {
                // Si le projet est dans un sous-dossier :
                dir('NOM_SOUS_DOSSIER') {
                    bat 'mvn clean install'
                }
                // Sinon :
                bat 'mvn clean install'
            }
        }

        stage('Create Docker Image') {
            steps {
                bat 'docker build -t VOTRE_USERNAME/pos .'
            }
        }

        stage('Run') {
            steps {
                script {
                    // Nettoyer le conteneur existant
                    bat 'docker rm -f test-pos || true'
                    bat "docker run --name test-pos -d -p 8585:8282 VOTRE_USERNAME/pos"
                }
            }
        }
    }
}
```

## Vérifications finales

1. **Dépôt GitHub**
   - [ ] Code bien poussé
   - [ ] Structure Maven correcte
   - [ ] Fichiers nécessaires présents

2. **Build local**
   - [ ] `mvn clean install` fonctionne
   - [ ] Tests passent
   - [ ] JAR généré

3. **Docker**
   - [ ] Dockerfile présent et correct
   - [ ] Build Docker fonctionne localement

## Prochaines étapes

Après la préparation du projet, passez à la partie D : Création du Pipeline Jenkins.
