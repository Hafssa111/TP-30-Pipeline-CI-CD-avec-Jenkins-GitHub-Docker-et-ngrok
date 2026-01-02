# Guide de Configuration de Maven dans Jenkins

## Partie B - Configuration de Maven dans Jenkins

### Objectif
Permettre au pipeline Jenkins d'utiliser Maven sans configuration manuelle dans chaque job.

### Tâche 3 : Accéder à la configuration des outils

1. **Ouvrir le menu Manage Jenkins**
   - Connectez-vous à Jenkins : `http://localhost:8080`
   - Sur le tableau de bord (Dashboard), cliquer sur "Manage Jenkins" dans le menu de gauche

2. **Accéder à Tools**
   - Dans la page Manage Jenkins, cliquer sur "Tools"
   - Cette section permet de configurer les outils globaux pour Jenkins

### Tâche 4 : Ajouter Maven

1. **Trouver la section Maven installations**
   - Descendre dans la page jusqu'à la section "Maven installations"
   - Cliquer sur "Add Maven"

2. **Configurer l'installation Maven**
   - **Name** : `maven`
     - Ce nom est important car il sera utilisé dans le script Jenkins
     - Doit correspondre exactement à celui utilisé dans le pipeline : `tools { maven 'maven' }`
   
   - **Install automatically** : cocher cette case
     - Cela permet à Jenkins de télécharger et installer Maven automatiquement
   
   - **Version** : choisir `3.9.6` (ou une version récente stable)
     - Sélectionner dans la liste déroulante des versions disponibles

3. **Enregistrer la configuration**
   - Cliquer sur "Save" en bas de la page
   - Jenkins va automatiquement télécharger et configurer la version de Maven spécifiée

## Configuration détaillée

### Options supplémentaires

1. **Maven home**
   - Si vous cochez "Install automatically", ce champ sera rempli automatiquement
   - Si vous préférez utiliser une installation locale existante :
     - Décochez "Install automatically"
     - Spécifiez le chemin vers votre installation Maven
     - Exemple : `C:\Program Files\Apache\maven`

2. **Automatic installer**
   - Choisissez "Install from Apache"
   - C'est l'option recommandée pour une installation standard

### Vérifications de l'installation

1. **Vérifier que Maven est installé**
   - Retournez au tableau de bord
   - Créez un job de test pour vérifier que Maven est accessible
   - Vous pouvez aussi vérifier dans les logs système de Jenkins

2. **Test avec une commande simple**
   - Dans un job Freestyle, ajoutez une étape "Execute Windows batch command"
   - Entrez : `mvn --version`
   - Lancez le build pour vérifier que Maven est bien configuré

## Integration avec le pipeline

### Utilisation dans Jenkinsfile
Le nom configuré (`maven`) sera utilisé dans votre pipeline Jenkins :

```groovy
pipeline {
    agent any
    tools {
        maven 'maven'  // Doit correspondre exactement au nom configuré
    }
    
    stages {
        stage('Build') {
            steps {
                bat 'mvn clean install'
            }
        }
    }
}
```

### Avantages de cette configuration

1. **Centralisée** : Tous les jobs utilisent la même version de Maven
2. **Automatique** : Pas besoin d'installer Maven manuellement sur le serveur
3. **Flexible** : Facile de changer de version pour tous les jobs
4. **Reproductible** : Les builds sont cohérents sur différentes machines

## Dépannage

### Problèmes courants

1. **Maven n'est pas trouvé**
   - Vérifiez que le nom dans le pipeline correspond exactement à celui configuré
   - Redémarrez Jenkins après la configuration

2. **Téléchargement échoue**
   - Vérifiez votre connexion Internet
   - Vérifiez que le firewall n' bloque pas le téléchargement

3. **Permissions**
   - Assurez-vous que Jenkins a les droits d'écriture dans son répertoire d'installation
   - Vérifiez les permissions du service Jenkins

### Logs utiles
- Logs Jenkins : `Manage Jenkins` → `System Log`
- Logs des tools : Vérifiez les logs lors du premier build utilisant Maven

## Prochaines étapes

Après la configuration de Maven, passez à la partie C : Préparation du projet Spring Boot.
