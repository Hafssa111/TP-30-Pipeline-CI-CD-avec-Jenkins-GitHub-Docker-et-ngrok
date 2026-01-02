# Guide de Configuration ngrok et Webhooks GitHub

## Partie F - ngrok + Webhook GitHub : Déclenchement automatique

### Problème
Jenkins fonctionne en local (`http://localhost:8080`) mais GitHub ne peut pas appeler directement cette URL depuis Internet.

### Solution
ngrok crée un tunnel sécurisé et expose Jenkins via une URL publique accessible depuis GitHub.

## Étape 1 - Installation et configuration de ngrok

### Tâche 10 : Télécharger ngrok

1. **Télécharger ngrok**
   - Aller sur https://ngrok.com/download
   - Télécharger la version Windows (zip file)
   - Extraire ngrok.exe dans un dossier, par exemple `C:\ngrok`

2. **Alternative avec PowerShell**
   ```powershell
   # Créer le dossier
   New-Item -ItemType Directory -Path "C:\ngrok" -Force
   
   # Télécharger ngrok
   Invoke-WebRequest -Uri "https://bin.equinox.io/c/bNyj1mQVY4c/ngrok-v3-stable-windows-amd64.zip" -OutFile "C:\ngrok\ngrok.zip"
   
   # Extraire
   Expand-Archive -Path "C:\ngrok\ngrok.zip" -DestinationPath "C:\ngrok" -Force
   ```

### Tâche 11 : Ajouter ngrok dans le PATH (optionnel mais recommandé)

1. **Via l'interface graphique Windows**
   - Ouvrir "Variables d'environnement" :
     - Rechercher "Variables d'environnement" dans le menu Démarrer
     - Cliquer sur "Modifier les variables d'environnement système"
   - Dans "Variables système", cliquer sur "Path" puis "Modifier"
   - Cliquer sur "Nouveau" et ajouter `C:\ngrok`
   - Valider toutes les fenêtres

2. **Via PowerShell (administrateur)**
   ```powershell
   # Ajouter ngrok au PATH système
   [Environment]::SetEnvironmentVariable("Path", $env:Path + ";C:\ngrok", "Machine")
   
   # Redémarrer PowerShell pour que les changements prennent effet
   ```

3. **Vérifier l'installation**
   ```bash
   # Ouvrir un nouveau terminal
   ngrok version
   ```

### Tâche 12 : Récupérer et configurer l'authtoken

1. **Créer un compte ngrok**
   - Aller sur https://ngrok.com/signup
   - Créer un compte ou se connecter avec GitHub/Google

2. **Récupérer l'authtoken**
   - Sur le tableau de bord ngrok
   - Aller dans "Your Authtoken"
   - Copier la commande `ngrok config add-authtoken <TOKEN>`

3. **Configurer l'authtoken**
   ```bash
   # Exécuter la commande avec votre token
   ngrok config add-authtoken <VOTRE_NGROK_AUTHTOKEN>
   ```

4. **Vérifier la configuration**
   ```bash
   # Vérifier la configuration
   ngrok config check
   ```

### Tâche 13 : Créer le tunnel vers Jenkins

1. **Vérifier que Jenkins est accessible**
   ```bash
   # Tester Jenkins localement
   curl http://localhost:8080
   # Ou ouvrir http://localhost:8080 dans le navigateur
   ```

2. **Lancer ngrok**
   ```bash
   # Créer un tunnel HTTP vers le port 8080
   ngrok http 8080
   ```

3. **Notez l'URL publique**
   - ngrok affiche une sortie comme :
   ```
   Session Status                online
   Account                       VotreNom (Plan: Free)
   Version                       3.x.x
   Region                        United States (us-cal-1)
   Web Interface                 http://127.0.0.1:4040
   Forwarding                    https://1f36-196-64-173-133.ngrok-free.app -> http://localhost:8080
   
   Connections                   ttl     opn     rt1     rt5     p50     p90
                                 0       0       0.00    0.00    0.00    0.00
   ```
   - **Important** : Notez l'URL HTTPS (ex: `https://1f36-196-64-173-133.ngrok-free.app`)

4. **Tester l'URL ngrok**
   - Ouvrir l'URL ngrok dans votre navigateur
   - Vous devriez voir la page de Jenkins

## Étape 2 - Créer un webhook dans GitHub

### Tâche 14 : Ajouter le webhook côté GitHub

1. **Accéder aux settings du dépôt**
   - Aller sur votre dépôt GitHub
   - Cliquer sur "Settings" → "Webhooks"

2. **Créer un nouveau webhook**
   - Cliquer sur "Add webhook"
   - Remplir les champs :
     - **Payload URL** : `https://<URL_NGROK>/github-webhook/`
       - Remplacez `<URL_NGROK>` par votre URL ngrok
       - Gardez `/github-webhook/` à la fin
     - **Content type** : `application/json`
     - **Secret** : Laisser vide pour l'instant
     - **Which events would you like to trigger this webhook?** : 
       - Cocher "Just the `push` event"
     - **Active** : Coché

3. **Enregistrer le webhook**
   - Cliquer sur "Add webhook"
   - GitHub enverra un ping de test

4. **Vérifier le webhook**
   - Dans la liste des webhooks, vérifiez que :
     - Le statut est une coche verte ✓
     - La dernière delivery a le statut "200"

## Étape 3 - Configurer Jenkins pour intégrer GitHub

### Tâche 15 : Installer le plugin GitHub Integration

1. **Accéder aux plugins Jenkins**
   - Jenkins : `Manage Jenkins` → `Plugins`
   - Cliquer sur "Available plugins"

2. **Rechercher et installer**
   - Rechercher "GitHub Integration"
   - Cocher "GitHub Integration Plugin for Jenkins"
   - Cliquer sur "Install without restart"
   - Redémarrer Jenkins si nécessaire

### Tâche 16 : Configurer l'URL Jenkins publiée

1. **Accéder à la configuration système**
   - Jenkins : `Manage Jenkins` → `System`

2. **Configurer l'URL Jenkins**
   - Chercher la section "GitHub" ou "GitHub Pull Requests"
   - Dans le champ "Published Jenkins URL", entrer votre URL ngrok
     - Exemple : `https://1f36-196-64-173-133.ngrok-free.app`
   - **Important** : Ne pas inclure `/github-webhook/`
   - Cliquer sur "Save"

## Étape 4 - Test complet du déclenchement automatique

### Tâche 17 : Modifier le code et pousser sur GitHub

1. **Modifier le code du projet**
   - Ouvrir votre projet Spring Boot dans votre IDE
   - Modifier un contrôleur ou une classe :
   ```java
   @GetMapping
   public String hello() {
       return "Hello from Jenkins CI/CD :)";
   }
   ```

2. **Commettre et pousser**
   ```bash
   git add .
   git commit -m "Update message for Jenkins test"
   git push origin main
   ```

3. **Vérifier côté GitHub**
   - Aller dans votre dépôt GitHub
   - Settings → Webhooks → Votre webhook
   - Vérifier dans "Recent Deliveries" :
     - Un nouvel événement "push"
     - Statut HTTP : 200 (vert)

### Tâche 18 : Vérifier côté Jenkins

1. **Vérifier le déclenchement automatique**
   - Jenkins Dashboard → Votre job
   - Vous devriez voir un nouveau build qui a démarré automatiquement

2. **Analyser le build**
   - Ouvrir le build le plus récent
   - Vérifier la "Stage View" :
     - Git Clone ✓
     - Build ✓
     - Create Docker Image ✓
     - Run ✓

3. **Vérifier le déploiement Docker**
   ```bash
   # Vérifier que le conteneur est en cours
   docker ps
   
   # Tester l'application
   curl http://localhost:8585
   # Ou ouvrir http://localhost:8585 dans le navigateur
   ```

## Dépannage ngrok et Webhooks

### Problèmes courants

1. **ngrok ne démarre pas**
   ```bash
   # Vérifier l'authtoken
   ngrok config check
   
   # Réinitialiser si nécessaire
   ngrok config check --reset
   ```

2. **Webhook ne fonctionne pas**
   - Vérifier l'URL dans GitHub : `https://<URL_NGROK>/github-webhook/`
   - Vérifier que ngrok est en cours d'exécution
   - Vérifier les logs dans GitHub : "Recent Deliveries"

3. **Jenkins ne reçoit pas le webhook**
   - Vérifier que le plugin GitHub Integration est installé
   - Vérifier l'URL Jenkins publiée dans System Configuration
   - Redémarrer Jenkins

4. **URL ngrok change**
   - Avec le plan gratuit ngrok, l'URL change à chaque redémarrage
   - Il faut mettre à jour le webhook GitHub à chaque fois

### Scripts utiles

1. **Script de démarrage ngrok**
   ```bash
   # start-ngrok.bat
   @echo off
   echo Démarrage de ngrok pour Jenkins...
   ngrok http 8080
   pause
   ```

2. **Script de mise à jour webhook**
   ```bash
   # update-webhook.sh (nécessite GitHub CLI)
   gh api repos/:owner/:repo/hooks/:hook_id \
     --method PATCH \
     --field config.url=https://NEW_NGROK_URL/github-webhook/
   ```

## Bonnes pratiques

1. **Sécurité**
   - Ne jamais partager votre authtoken ngrok
   - Utiliser des secrets pour les webhooks en production
   - Limiter les événements déclenchés (seulement les pushes nécessaires)

2. **Stabilité**
   - Pour un usage régulier, considérer un plan ngrok payant (URL fixe)
   - Mettre en place des monitors pour vérifier que ngrok tourne
   - Configurer ngrok pour qu'il redémarre automatiquement

3. **Monitoring**
   - Vérifier régulièrement les webhooks GitHub
   - Surveiller les logs Jenkins pour les erreurs de webhook
   - Tester le pipeline régulièrement

## Prochaines étapes

Votre pipeline CI/CD est maintenant complètement configuré et fonctionnel !
- Les pushes sur GitHub déclenchent automatiquement le pipeline
- Jenkins build, teste, crée l'image Docker et déploie l'application
- Vous pouvez accéder à l'application déployée sur `http://localhost:8585`

Félicitations ! Vous avez mis en place un pipeline CI/CD complet.
