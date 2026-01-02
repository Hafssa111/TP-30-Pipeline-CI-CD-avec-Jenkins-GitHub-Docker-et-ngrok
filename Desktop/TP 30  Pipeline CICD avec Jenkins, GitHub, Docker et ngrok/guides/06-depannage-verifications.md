# Guide Complet de Dépannage et Vérifications

## Introduction
Ce guide vous aide à résoudre les problèmes courants et à vérifier que votre pipeline CI/CD fonctionne correctement.

## Checklist de Vérification Complète

### ✅ Prérequis Système

1. **Windows**
   - [ ] Windows 10/11 installé et à jour
   - [ ] Droits d'administrateur pour installer les logiciels

2. **Java**
   - [ ] JDK 17 ou 21 installé
   - [ ] Variable JAVA_HOME configurée
   - [ ] Java dans le PATH système
   ```bash
   # Vérifier
   java -version
   echo %JAVA_HOME%
   ```

3. **Git**
   - [ ] Git installé
   - [ ] Git configuré (user.name, user.email)
   ```bash
   # Vérifier
   git --version
   git config --list
   ```

4. **Docker**
   - [ ] Docker Desktop installé et démarré
   - [ ] Docker fonctionnel
   ```bash
   # Vérifier
   docker --version
   docker run hello-world
   ```

5. **Réseau**
   - [ ] Connexion Internet stable
   - [ ] Ports 8080 (Jenkins) et 8585 (application) non bloqués

### ✅ Installation Jenkins

1. **Jenkins accessible**
   - [ ] Jenkins démarré : `http://localhost:8080`
   - [ ] Page de login accessible
   - [ ] Plugins recommandés installés
   - [ ] Utilisateur admin créé

2. **Configuration Maven**
   - [ ] Maven ajouté dans Tools
   - [ ] Nom : `maven`
   - [ ] Version 3.9.6 configurée
   - [ ] Installation automatique cochée

3. **Plugins requis**
   - [ ] GitHub Integration Plugin installé
   - [ ] Pipeline plugin installé (normalement par défaut)

### ✅ Projet Spring Boot

1. **Dépôt GitHub**
   - [ ] Projet cloné depuis : `https://github.com/lachgar/jenkins.git`
   - [ ] Dépôt personnel créé sur GitHub
   - [ ] Code poussé vers le dépôt personnel
   - [ ] URL du dépôt personnel notée

2. **Build local**
   - [ ] `mvn clean install` fonctionne
   - [ ] Tests passent
   - [ ] Fichier JAR généré dans `target/`
   - [ ] Application démarrée localement avec `mvn spring-boot:run`

3. **Fichiers de configuration**
   - [ ] `Dockerfile` présent à la racine
   - [ ] `Jenkinsfile` configuré avec vos URLs
   - [ ] Structure Maven correcte

### ✅ Pipeline Jenkins

1. **Job créé**
   - [ ] Nouveau job Pipeline créé
   - [ ] Nom du job défini
   - [ ] Description ajoutée

2. **Configuration**
   - [ ] GitHub project configuré (optionnel)
   - [ ] GitHub hook trigger coché
   - [ ] Script de pipeline collé et adapté

3. **Variables du pipeline**
   - [ ] URL GitHub adaptée
   - [ ] Nom de l'image Docker adapté
   - [ ] Branch correcte (main/master)

### ✅ Docker

1. **Dockerfile valide**
   ```dockerfile
   FROM openjdk:17-jdk-slim
   COPY target/*.jar app.jar
   EXPOSE 8282
   ENTRYPOINT ["java", "-jar", "/app.jar"]
   ```

2. **Build Docker**
   - [ ] Image créée avec `docker build`
   - [ ] Conteneur lancé avec `docker run`
   - [ ] Application accessible sur le port configuré

### ✅ ngrok et Webhooks

1. **ngrok configuré**
   - [ ] ngrok téléchargé et installé
   - [ ] Authtoken configuré
   - [ ] Tunnel actif : `ngrok http 8080`
   - [ ] URL publique notée

2. **Webhook GitHub**
   - [ ] Webhook créé dans le dépôt GitHub
   - [ ] Payload URL : `https://<ngrok-url>/github-webhook/`
   - [ ] Content type : `application/json`
   - [ ] Push event sélectionné
   - [ ] Webhook actif et vert

3. **Intégration Jenkins**
   - [ ] URL Jenkins publiée configurée
   - [ ] Plugin GitHub Integration actif
   - [ ] Jenkins redémarré si nécessaire

## Dépannage Détaillé

### 🔴 Problèmes Jenkins

#### Jenkins ne démarre pas
```bash
# Vérifier le service Windows
services.msc
# Chercher "Jenkins"

# Vérifier les logs
# Chemin habituel : C:\ProgramData\Jenkins\.jenkins\logs
```

**Solutions :**
1. Redémarrer le service Jenkins
2. Vérifier les permissions du répertoire Jenkins
3. Changer le port (modifier `--httpPort=8080`)

#### "Please wait while Jenkins is getting ready"
**Causes :**
- Premier démarrage
- Mise à jour en cours
- Plugins en cours d'installation

**Solutions :**
1. Attendre (peut prendre 10-15 minutes)
2. Vérifier l'utilisation CPU/mémoire
3. Redémarrer Jenkins si bloqué

#### Maven non trouvé dans le pipeline
```groovy
# Dans le script Jenkins
tools {
    maven 'maven'  // Doit correspondre exactement
}
```

**Solutions :**
1. Vérifier le nom dans Manage Jenkins → Tools
2. Redémarrer Jenkins après configuration
3. Vérifier que l'installation automatique est terminée

### 🔴 Problèmes Git

#### Clone échoue
```bash
# Erreur fréquente : "Repository not found" ou "Authentication failed"
```

**Solutions :**
1. Vérifier l'URL du dépôt
2. Pour dépôt privé : ajouter credentials dans Jenkins
3. Vérifier la connexion Internet

#### Push échoue
```bash
# Erreur : "Permission denied" ou "Repository does not exist"
```

**Solutions :**
1. Vérifier les permissions sur le dépôt GitHub
2. Configurer SSH keys si nécessaire
3. Vérifier le remote git : `git remote -v`

### 🔴 Problèmes Maven

#### Build Maven échoue
```bash
# Erreurs fréquentes :
# - "Compilation failed"
# - "Tests failed"
# - "Dependency resolution failed"
```

**Solutions :**
1. Vérifier la version Java
2. Nettoyer le cache Maven : `mvn clean`
3. Vérifier Internet pour les dépendances
4. Exécuter en debug : `mvn clean install -X`

#### Tests qui échouent localement
**Solutions :**
1. Lancer les tests individuellement
2. Ignorer les tests pour debug : `mvn clean install -DskipTests`
3. Corriger les tests avant de continuer

### 🔴 Problèmes Docker

#### Docker Desktop ne démarre pas
**Solutions :**
1. Vérifier que WSL 2 est activé
2. Redémarrer Docker Desktop
3. Vérifier les ressources système (RAM, CPU)

#### Docker build échoue
```bash
# Erreurs fréquentes :
# - "COPY failed: no such file or directory"
# - "Unable to find image"
```

**Solutions :**
1. Vérifier que le JAR est généré : `dir target\*.jar`
2. Vérifier le Dockerfile (chemins, syntaxe)
3. Exécuter le build Maven avant Docker build

#### Conteneur ne démarre pas
```bash
# Vérifier
docker logs test-pos
docker ps -a
```

**Solutions :**
1. Vérifier les logs du conteneur
2. Vérifier les ports (conflits possibles)
3. Vérifier le point d'entrée du Dockerfile

#### Port déjà utilisé
```bash
# Solution
docker rm -f test-pos
# ou changer le port dans le pipeline
```

### 🔴 Problèmes ngrok

#### ngrok ne démarre pas
**Solutions :**
1. Vérifier l'authtoken : `ngrok config check`
2. Vérifier que le port 8080 est libre
3. Réinitialiser la configuration : `ngrok config check --reset`

#### URL ngrok inaccessible
**Solutions :**
1. Vérifier que Jenkins est accessible localement
2. Essayer un autre port ngrok
3. Vérifier le firewall Windows

#### URL change à chaque démarrage
**Normal avec ngrok gratuit. Solutions :**
1. Mettre à jour le webhook GitHub manuellement
2. Utiliser un script d'automatisation
3. Considérer un plan payant ngrok

### 🔴 Problèmes Webhooks

#### Webhook ne déclenche pas Jenkins
**Vérifications :**
1. Dans GitHub : Settings → Webhooks → Recent Deliveries
2. Statut doit être 200 (vert)
3. Response doit montrer que Jenkins a reçu le webhook

**Solutions :**
1. Vérifier l'URL : `https://<ngrok-url>/github-webhook/`
2. Vérifier que ngrok est actif
3. Redémarrer Jenkins
4. Réinstaller le plugin GitHub Integration

#### Erreur 404 sur webhook
**Causes :**
- URL incorrecte
- Jenkins pas démarré
- Plugin manquant

**Solutions :**
1. Vérifier l'URL exacte
2. Tester l'URL ngrok manuellement
3. Installer le plugin GitHub Integration

## Scripts Utiles

### script-nettoyage.bat
```batch
@echo off
echo Nettoyage complet de l'environnement...

echo Arrêt des conteneurs Docker...
docker stop test-pos 2>nul
docker rm test-pos 2>nul

echo Suppression des images Docker...
docker rmi votre-username/pos 2>nul

echo Nettoyage des caches Maven...
mvn clean

echo Nettoyage terminé !
pause
```

### script-verification.bat
```batch
@echo off
echo Verification de l'environnement CI/CD...

echo.
echo 1. Verification Java...
java -version
echo JAVA_HOME: %JAVA_HOME%

echo.
echo 2. Verification Git...
git --version

echo.
echo 3. Verification Docker...
docker --version
docker run hello-world

echo.
echo 4. Verification Maven...
mvn --version

echo.
echo 5. Verification Jenkins...
curl -s http://localhost:8080 >nul 2>&1
if %errorlevel% equ 0 (
    echo Jenkins: OK
) else (
    echo Jenkins: Non accessible
)

echo.
echo 6. Verification ngrok...
ngrok version

echo.
echo Verification terminee !
pause
```

### script-test-webhook.ps1
```powershell
# Script PowerShell pour tester le webhook GitHub
$webhookUrl = "https://VOTRE_URL_NGROK/github-webhook/"
$payload = @{
    "zen" = "Non-blocking is better than blocking."
    "hook_id" = 12345678
    "hook" = @{
        "type" = "Repository"
        "id" = 12345678
        "name" = "web"
        "active" = $true
        "events" = @("push", "pull_request")
        "config" = @{
            "content_type" = "json"
            "insecure_ssl" = "0"
            "url" = $webhookUrl
        }
    }
    "repository" = @{
        "id" = 35129377
        "name" = "public-repo"
        "full_name" = "baxterthehacker/public-repo"
    }
} | ConvertTo-Json -Depth 3

try {
    $response = Invoke-RestMethod -Uri $webhookUrl -Method POST -Body $payload -ContentType "application/json"
    Write-Host "Webhook test réussi!" -ForegroundColor Green
} catch {
    Write-Host "Erreur webhook: $($_.Exception.Message)" -ForegroundColor Red
}
```

## Monitoring et Maintenance

### Surveillance régulière

1. **Quotidienne**
   - Vérifier que Jenkins est accessible
   - Vérifier que ngrok est actif
   - Vérifier les derniers builds

2. **Hebdomadaire**
   - Nettoyer les anciennes images Docker
   - Vérifier l'espace disque
   - Mettre à jour les plugins Jenkins

3. **Mensuelle**
   - Mettre à jour les outils (Maven, Docker)
   - Vérifier les logs Jenkins
   - Optimiser le pipeline

### Alertes et Notifications

**Configuration email dans Jenkins :**
1. Manage Jenkins → Configure System
2. Email Notification
3. SMTP server settings
4. Tester la configuration

**Slack (optionnel) :**
1. Installer Slack Plugin
2. Configurer webhook Slack
3. Ajouter notifications dans le pipeline

## Performance et Optimisation

### Réduction du temps de build

1. **Cache Maven**
```groovy
// Dans le pipeline
bat 'mvn -Dmaven.repo.local=C:\\jenkins-maven-repo clean install'
```

2. **Docker layers optimisés**
```dockerfile
FROM openjdk:17-jdk-slim
WORKDIR /app
COPY target/*.jar app.jar
EXPOSE 8282
ENTRYPOINT ["java", "-jar", "/app.jar"]
```

3. **Parallélisation**
```groovy
parallel {
    stage('Unit Tests') {
        steps { bat 'mvn test' }
    }
    stage('Static Analysis') {
        steps { bat 'mvn sonar:sonar' }
    }
}
```

## Checklist Finale de Validation

### ✅ Pipeline complet fonctionnel

1. **Push GitHub → Déclenchement automatique**
   - [ ] Modification du code locale
   - [ ] Git commit et push
   - [ ] Webhook reçu par Jenkins (statut 200)
   - [ ] Build Jenkins démarré automatiquement

2. **Pipeline réussi**
   - [ ] Git Clone ✓
   - [ ] Build Maven ✓
   - [ ] Tests passés ✓
   - [ ] Image Docker créée ✓
   - [ ] Conteneur déployé ✓

3. **Application accessible**
   - [ ] Conteneur en cours : `docker ps`
   - [ ] Application répond : `curl http://localhost:8585`
   - [ ] Nouvelle version déployée

4. **Nettoyage automatique**
   - [ ] Workspace Jenkins nettoyé
   - [ ] Ancien conteneur supprimé
   - [ ] Logs conservés pour debug

Félicitations ! Votre pipeline CI/CD est maintenant complètement opérationnel 🎉
