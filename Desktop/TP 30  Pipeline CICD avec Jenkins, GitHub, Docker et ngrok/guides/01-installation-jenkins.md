# Guide d'Installation et Configuration de Jenkins

## Partie A - Installation de Jenkins

### Tâche 1 : Installation de Jenkins

1. **Télécharger Jenkins**
   - Ouvrir la page officielle d'installation Jenkins pour Windows
   - URL : https://www.jenkins.io/download/
   - Choisir "Windows" et télécharger l'installeur Windows (version stable)

2. **Lancer l'installation**
   - Exécuter l'installeur téléchargé
   - Suivre l'assistant d'installation
   - Accepter les options par défaut
   - Choisir le port 8080 (par défaut)

3. **Vérifier l'installation**
   - Ouvrir un navigateur web
   - Aller à `http://localhost:8080`
   - Patienter pendant l'initialisation de Jenkins

### Tâche 2 : Accès au Dashboard Jenkins

1. **Récupérer le mot de passe admin**
   - Jenkins affiche le chemin vers le fichier contenant le mot de passe initial
   - Généralement : `C:\ProgramData\Jenkins\.jenkins\secrets\initialAdminPassword`
   - Copier ce mot de passe

2. **Configuration initiale**
   - Coller le mot de passe dans l'interface web
   - Cliquer sur "Continue"
   - Choisir "Install suggested plugins" (plugins recommandés)
   - Attendre la fin de l'installation des plugins

3. **Créer le premier utilisateur admin**
   - Remplir le formulaire avec :
     - Username : `admin` (ou votre choix)
     - Password : choisir un mot de passe sécurisé
     - Full name : votre nom
     - Email : votre email
   - Cliquer sur "Save and Continue"

4. **Configuration de l'URL Jenkins**
   - Conserver l'URL par défaut : `http://localhost:8080/`
   - Cliquer sur "Save and Finish"

5. **Accès au Dashboard**
   - Cliquer sur "Start using Jenkins"
   - Vous arrivez sur le tableau de bord (Dashboard)

## Notes importantes

### "Please wait while Jenkins is getting ready..."
- C'est normal lors du premier démarrage
- L'initialisation peut prendre plusieurs minutes
- Ne fermez pas l'onglet du navigateur

### Ports et firewall
- Jenkins utilise par défaut le port 8080
- Vérifiez que le port n'est pas bloqué par votre firewall
- Si le port 8080 est utilisé, vous pouvez en choisir un autre lors de l'installation

### Service Windows
- Jenkins s'installe comme service Windows
- Le service démarre automatiquement avec Windows
- Vous pouvez gérer le service via `services.msc`

## Vérifications post-installation

1. **Jenkins accessible**
   - Ouvrir `http://localhost:8080`
   - Vérifier que vous pouvez vous connecter avec votre compte admin

2. **Plugins installés**
   - Aller dans `Manage Jenkins` → `Plugins`
   - Vérifier que les plugins recommandés sont installés

3. **Espace disque**
   - Jenkins nécessite de l'espace pour les builds et les logs
   - Vérifiez l'espace disponible sur le disque d'installation

## Prochaines étapes

Après l'installation de Jenkins, passez à la partie B : Configuration de Maven dans Jenkins.
