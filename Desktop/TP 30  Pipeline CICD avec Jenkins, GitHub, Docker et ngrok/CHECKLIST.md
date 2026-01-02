# Checklist Complète du TP 30 - Pipeline CI/CD

## 🎯 Objectif Final
Mettre en place un pipeline CI/CD complet qui se déclenche automatiquement lors d'un push sur GitHub, build le projet Spring Boot, crée une image Docker et déploie l'application.

## 📋 Checklist Détaillée

### Phase 1: Prérequis et Installation

#### ✅ Vérification des prérequis
- [ ] Windows 10/11 installé et à jour
- [ ] Droits d'administrateur disponibles
- [ ] Connexion Internet stable

#### ✅ Installation Java
- [ ] JDK 17 ou 21 téléchargé depuis Oracle ou OpenJDK
- [ ] Installation terminée
- [ ] Variable JAVA_HOME configurée
- [ ] Java ajouté au PATH système
- [ ] Redémarrage de l'ordinateur effectué

#### ✅ Installation Git
- [ ] Git pour Windows téléchargé depuis git-scm.com
- [ ] Installation avec options par défaut
- [ ] Configuration utilisateur: `git config --global user.name "Votre Nom"`
- [ ] Configuration email: `git config --global user.email "votre@email.com"`

#### ✅ Installation Docker
- [ ] Docker Desktop téléchargé depuis docker.com
- [ ] Installation terminée
- [ ] Docker Desktop démarré
- [ ] WSL 2 activé si nécessaire
- [ ] Test: `docker run hello-world` fonctionne

### Phase 2: Installation Jenkins

#### ✅ Installation Jenkins
- [ ] Jenkins téléchargé depuis jenkins.io
- [ ] Installation Windows terminée
- [ ] Jenkins accessible sur http://localhost:8080
- [ ] Mot de passe initial récupéré
- [ ] Plugins recommandés installés
- [ ] Utilisateur admin créé

#### ✅ Configuration Maven dans Jenkins
- [ ] Accès à Manage Jenkins → Tools
- [ ] Ajout de Maven installation nommée "maven"
- [ ] Installation automatique cochée
- [ ] Version 3.9.6 sélectionnée
- [ ] Configuration sauvegardée
- [ ] Jenkins redémarré

### Phase 3: Préparation Projet Spring Boot

#### ✅ Clonage du projet
- [ ] Projet cloné: `git clone https://github.com/lachgar/jenkins.git`
- [ ] Navigation dans le dossier du projet
- [ ] Structure du projet vérifiée

#### ✅ Test local du projet
- [ ] Build Maven exécuté: `mvn clean install`
- [ ] Tests passés avec succès
- [ ] Fichier JAR généré dans target/
- [ ] Application démarrée localement: `mvn spring-boot:run`
- [ ] Application accessible sur http://localhost:8080

#### ✅ Configuration GitHub
- [ ] Compte GitHub accessible
- [ ] Nouveau dépôt créé (ex: first-test-jenkins)
- [ ] URL du dépôt personnel notée
- [ ] Remote git configuré: `git remote set-url origin https://github.com/USERNAME/REPO.git`
- [ ] Code poussé vers le dépôt personnel
- [ ] Fichiers présents sur GitHub vérifiés

### Phase 4: Configuration Pipeline Jenkins

#### ✅ Création du job Jenkins
- [ ] New Item créé dans Jenkins
- [ ] Nom du job défini (ex: my-project-spring-boot)
- [ ] Type Pipeline sélectionné
- [ ] Description ajoutée

#### ✅ Configuration du job
- [ ] GitHub project configuré avec URL du dépôt
- [ ] GitHub hook trigger coché
- [ ] Script de pipeline collé et adapté
- [ ] Variables modifiées (URL GitHub, nom image Docker)
- [ ] Configuration sauvegardée

#### ✅ Test du pipeline
- [ ] Build Now lancé manuellement
- [ ] Git Clone réussi
- [ ] Build Maven réussi
- [ ] Image Docker créée
- [ ] Conteneur démarré
- [ ] Application accessible sur http://localhost:8585

### Phase 5: Configuration ngrok et Webhooks

#### ✅ Installation ngrok
- [ ] ngrok téléchargé depuis ngrok.com
- [ ] Fichier extrait dans C:\ngrok
- [ ] ngrok ajouté au PATH (optionnel)
- [ ] Compte ngrok créé
- [ ] Authtoken configuré: `ngrok config add-authtoken <TOKEN>`
- [ ] Configuration vérifiée: `ngrok config check`

#### ✅ Tunnel ngrok créé
- [ ] Jenkins accessible localement vérifié
- [ ] ngrok démarré: `ngrok http 8080`
- [ ] URL publique ngrok notée
- [ ] URL ngrok testée dans navigateur

#### ✅ Webhook GitHub configuré
- [ ] Accès aux Settings du dépôt GitHub
- [ ] Webhook créé avec URL: `https://<ngrok-url>/github-webhook/`
- [ ] Content type: application/json
- [ ] Push event sélectionné
- [ ] Webhook activé
- [ ] Ping de test réussi (statut 200)

#### ✅ Intégration Jenkins-GitHub
- [ ] Plugin GitHub Integration installé
- [ ] URL Jenkins publiée configurée avec URL ngrok
- [ ] Jenkins redémarré
- [ ] Configuration vérifiée

### Phase 6: Test Final et Validation

#### ✅ Test du déclenchement automatique
- [ ] Modification du code source effectuée
- [ ] Git commit effectué
- [ ] Git push effectué
- [ ] Webhook reçu par Jenkins (statut 200 vérifié)
- [ ] Build Jenkins démarré automatiquement
- [ ] Pipeline exécuté avec succès

#### ✅ Validation finale
- [ ] Application déployée accessible
- [ ] Conteneur Docker en cours d'exécution
- [ ] Logs de l'application consultés
- [ ] Pipeline fonctionnel end-to-end

## 🔧 Scripts Utilitaires

### Scripts disponibles
- [ ] `scripts/verification.bat` - Vérification de tous les prérequis
- [ ] `scripts/nettoyage.bat` - Nettoyage complet de l'environnement
- [ ] `scripts/start-ngrok.bat` - Démarrage de ngrok pour Jenkins
- [ ] `scripts/test-deploiement.bat` - Test du déploiement final

### Fichiers de configuration
- [ ] `Jenkinsfile` - Script du pipeline Jenkins
- [ ] `Dockerfile` - Configuration Docker pour l'application
- [ ] `README.md` - Documentation complète du TP

## 🚀 Validation Finale

### ✅ Tests à effectuer
1. **Push GitHub → Déclenchement automatique**
   - [ ] Modification du code locale validée
   - [ ] Git commit et push réussis
   - [ ] Webhook reçu par Jenkins (statut 200)
   - [ ] Build Jenkins démarré automatiquement

2. **Pipeline complet**
   - [ ] Git Clone ✓
   - [ ] Build Maven ✓
   - [ ] Tests passés ✓
   - [ ] Image Docker créée ✓
   - [ ] Conteneur déployé ✓

3. **Application fonctionnelle**
   - [ ] Conteneur en cours: `docker ps`
   - [ ] Application répond: `curl http://localhost:8585`
   - [ ] Nouvelle version déployée et accessible

## 📚 Documentation

### Guides consultés
- [ ] `guides/01-installation-jenkins.md` - Guide installation Jenkins
- [ ] `guides/02-configuration-maven.md` - Configuration Maven Jenkins
- [ ] `guides/03-preparation-projet.md` - Préparation projet Spring Boot
- [ ] `guides/04-ngrok-webhooks.md` - Configuration ngrok et webhooks
- [ ] `guides/05-creation-pipeline.md` - Création pipeline Jenkins
- [ ] `guides/06-depannage-verifications.md` - Dépannage complet

## 🎉 Résultat Attendu

À la fin de ce TP, vous devez avoir :

1. **Un pipeline CI/CD fonctionnel** qui se déclenche automatiquement
2. **Une application Spring Boot** qui se build et se déploie automatiquement
3. **Une compréhension complète** de CI/CD avec Jenkins, Docker, GitHub et ngrok
4. **Une configuration réutilisable** pour d'autres projets

## 🔍 Points Clés à Retenir

- **CI (Continuous Integration)**: Build et tests automatiques à chaque push
- **CD (Continuous Deployment)**: Déploiement automatique après build réussi
- **Webhooks**: Mécanisme de déclenchement automatique
- **ngrok**: Exposition de services locaux à Internet
- **Docker**: Conteneurisation et déploiement cohérent

---

**Félicitations !** 🎊 Vous avez mis en place un pipeline CI/CD complet et moderne.
