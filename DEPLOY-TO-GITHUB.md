# 🚀 Déploiement sur GitHub - Guide complet

## 📋 Vue d'ensemble

Ce guide vous accompagne pour pousser le template sur GitHub et le configurer pour GitHub Classroom.

---

## ÉTAPE 1 : Pousser le template sur GitHub

### Option A : Via GitHub CLI (recommandé)

```bash
# Se placer dans le dossier du template
cd "D:\WWW_CDPI\memory\templates-no-js\memory-game-mvc-simple-no-js-clean"

# Initialiser Git
git init

# Ajouter tous les fichiers
git add .

# Premier commit
git commit -m "Initial commit: Memory Game MVC Template (sans JS) - 20 issues complètes"

# Créer le repository sur GitHub (REMPLACEZ par votre organisation)
gh repo create Promo2025-DWWM-Toulon/memory-game-mvc-no-js-template \
  --private \
  --source=. \
  --remote=origin \
  --push \
  --description "Template Memory Game MVC 100% PHP (sans JavaScript) avec 20 issues pédagogiques"

# Marquer comme template repository
gh api repos/Promo2025-DWWM-Toulon/memory-game-mvc-no-js-template -X PATCH -f is_template=true

echo "✅ Repository créé et marqué comme template !"
```

### Option B : Via interface web GitHub

**1. Initialiser Git localement**

```bash
cd "D:\WWW_CDPI\memory\templates-no-js\memory-game-mvc-simple-no-js-clean"

git init
git add .
git commit -m "Initial commit: Memory Game MVC Template (sans JS)"
```

**2. Créer le repository sur GitHub.com**

1. Aller sur https://github.com/organizations/Promo2025-DWWM-Toulon
2. Cliquer sur **"New repository"**
3. Remplir :
   - **Repository name** : `memory-game-mvc-no-js-template`
   - **Description** : "Template Memory Game MVC 100% PHP (sans JavaScript)"
   - **Visibility** : Private
   - ❌ Ne pas initialiser avec README (on a déjà tout)
4. Cliquer sur **"Create repository"**

**3. Pousser le code**

```bash
# Ajouter le remote (REMPLACEZ l'URL si nécessaire)
git remote add origin https://github.com/Promo2025-DWWM-Toulon/memory-game-mvc-no-js-template.git

# Pousser sur main
git branch -M main
git push -u origin main
```

**4. Marquer comme template**

1. Aller sur le repository : https://github.com/Promo2025-DWWM-Toulon/memory-game-mvc-no-js-template
2. Cliquer sur **"Settings"**
3. Cocher ✅ **"Template repository"**
4. Cliquer sur **"Save"**

---

## ÉTAPE 2 : Vérifier le repository

### Checklist de vérification

```bash
# Vérifier que tout est poussé
gh repo view Promo2025-DWWM-Toulon/memory-game-mvc-no-js-template

# Vérifier les fichiers
gh api repos/Promo2025-DWWM-Toulon/memory-game-mvc-no-js-template/contents

# Vérifier que c'est bien un template
gh api repos/Promo2025-DWWM-Toulon/memory-game-mvc-no-js-template --jq '.is_template'
# Doit afficher : true
```

### Via l'interface web

1. Aller sur https://github.com/Promo2025-DWWM-Toulon/memory-game-mvc-no-js-template
2. Vérifier :
   - ✅ Badge "Template" visible en haut
   - ✅ README.md s'affiche correctement
   - ✅ Dossier `.github/ISSUE_TEMPLATE/` contient 20 fichiers
   - ✅ Structure complète (core/, app/, public/, etc.)

---

## ÉTAPE 3 : Créer l'assignment GitHub Classroom

### A. Accéder à GitHub Classroom

1. Se connecter sur https://classroom.github.com/
2. Sélectionner (ou créer) votre classroom
3. URL recommandée : https://classroom.github.com/classrooms/231356331-promo2025-dwwm-toulon-classroom

### B. Créer le nouvel assignment

1. Cliquer sur **"New assignment"**

2. **Assignment basics**
   - **Assignment title** : `Memory Game MVC - 100% PHP (Sans JavaScript)`
   - **Assignment type** : ✅ Individual assignment
   - **Deadline** (optionnel) : Exemple : 05/12/2025 à 23:59

3. **Add a starter code repository**
   - Cliquer sur **"Add a template repository"**
   - Chercher : `Promo2025-DWWM-Toulon/memory-game-mvc-no-js-template`
   - Sélectionner le template

4. **Permissions**
   - ✅ **Give students admin access to their repository** (permet de créer les issues)
   - ✅ **Enable feedback pull request** (recommandé pour le suivi)

5. **Supported editors** (optionnel)
   - Visual Studio Code
   - PhpStorm

6. Cliquer sur **"Create assignment"**

### C. Récupérer le lien d'invitation

Une fois l'assignment créé, GitHub Classroom génère un lien :

```
https://classroom.github.com/a/XXXXXXXX
```

**💾 COPIER ET SAUVEGARDER CE LIEN !**

---

## ÉTAPE 4 : Partager aux apprenants

### Email / Message d'invitation

```markdown
# 🎮 Nouveau projet : Memory Game MVC (100% PHP)

Bonjour à tous,

Vous allez développer un jeu Memory en architecture MVC avec PHP pur (sans JavaScript).

## 🔗 Lien d'invitation GitHub Classroom

**👉 https://classroom.github.com/a/XXXXXXXX**

## 📚 Instructions

1. **Cliquer sur le lien** ci-dessus
2. **Accepter l'assignment**
3. **Votre repository personnel** sera créé automatiquement
4. **Attendre** quelques minutes (le template est copié)
5. **Cloner** votre repository :
   ```bash
   git clone https://github.com/Promo2025-DWWM-Toulon/memory-game-mvc-no-js-VOTRE-NOM.git
   cd memory-game-mvc-no-js-VOTRE-NOM
   ```

6. **Créer vos issues GitHub** depuis les templates :
   - Aller sur GitHub → Issues → New Issue
   - Vous verrez 20 templates (Issue #1, Issue #2, etc.)
   - Créer toutes les issues (ou au moins les 5 premières)

7. **Suivre le guide d'installation** : Lire `INSTALLATION.md`

8. **Commencer par l'Issue #1** : Configuration de l'environnement

## 🎯 Objectifs du projet

- Maîtriser l'architecture MVC
- Développer en PHP Orienté Objet
- Gérer une base de données MySQL
- Utiliser Sessions et Cookies
- Créer une application web complète

## ⏱️ Durée estimée

**14-16 heures** (3-4 jours de travail)

## 🆘 Besoin d'aide ?

- **Lire l'issue correspondante** (instructions très détaillées)
- **Me contacter** sur Discord/Email
- **Créer une issue** avec le label "help"

## 📋 Checklist de démarrage

- [ ] Accepter l'invitation GitHub Classroom
- [ ] Cloner le repository
- [ ] Installer les dépendances (composer install)
- [ ] Configurer .env
- [ ] Créer la base de données (memory.sql)
- [ ] Créer les 20 issues GitHub depuis les templates
- [ ] Commencer l'Issue #1

**Deadline** : [DATE] à 23:59

**Bon courage ! 🚀**

---

**Questions ?** Répondez à ce message ou contactez-moi sur Discord.
```

---

## ÉTAPE 5 : Créer les issues pour les apprenants (optionnel)

### Option A : Les apprenants créent leurs issues (recommandé)

Avantage : Ils apprennent à utiliser les templates GitHub.

**Instructions pour les apprenants :**

```markdown
## Comment créer vos issues

1. Aller sur votre repository GitHub
2. Cliquer sur **"Issues"** → **"New issue"**
3. Vous verrez 20 templates disponibles
4. Cliquer sur **"Get started"** pour l'Issue #1
5. Le titre et le contenu sont pré-remplis
6. Cliquer sur **"Submit new issue"**
7. Répéter pour les issues #2, #3, etc.

**Astuce :** Créez au moins les 5 premières issues pour démarrer.
```

### Option B : Script pour créer automatiquement (avancé)

Si vous voulez créer les issues automatiquement pour tous les apprenants :

```bash
# Voir le fichier create-issues-batch.py dans le dossier parent
cd "D:\WWW_CDPI\memory\templates-no-js"

# Créer les issues pour tous les repos qui matchent le pattern
python create-issues-batch.py Promo2025-DWWM-Toulon "memory-game-mvc-no-js-*"
```

---

## ÉTAPE 6 : Suivi des apprenants

### Dashboard GitHub Classroom

1. Aller sur https://classroom.github.com/
2. Sélectionner votre assignment
3. Vous verrez :
   - ✅ Qui a accepté l'invitation
   - 📊 Nombre de commits
   - 🔀 Pull requests
   - ✅ Issues fermées

### Commandes CLI pour le suivi

```bash
# Voir tous les repositories créés
gh repo list Promo2025-DWWM-Toulon | grep memory-game-mvc-no-js

# Voir la progression d'un apprenant
gh issue list --repo Promo2025-DWWM-Toulon/memory-game-mvc-no-js-john --state closed

# Voir les derniers commits
gh api repos/Promo2025-DWWM-Toulon/memory-game-mvc-no-js-john/commits | jq '.[0:5] | .[] | .commit.message'
```

---

## 📊 Monitoring quotidien (script)

Créer un script `monitor-students.sh` :

```bash
#!/bin/bash

ORG="Promo2025-DWWM-Toulon"
PATTERN="memory-game-mvc-no-js-*"

echo "📊 Dashboard Memory Game MVC - $(date)"
echo "═══════════════════════════════════════════════════"

gh repo list "$ORG" --json name --jq '.[].name' | grep -E "^${PATTERN/\*/.*}$" | while read repo; do
    FULL_REPO="$ORG/$repo"

    # Statistiques
    TOTAL_ISSUES=$(gh issue list --repo "$FULL_REPO" --json number --jq '. | length')
    CLOSED_ISSUES=$(gh issue list --repo "$FULL_REPO" --state closed --json number --jq '. | length')
    COMMITS=$(gh api repos/"$FULL_REPO"/commits --jq '. | length')

    # Calculer progression
    if [ "$TOTAL_ISSUES" -gt 0 ]; then
        PROGRESS=$((CLOSED_ISSUES * 100 / TOTAL_ISSUES))
    else
        PROGRESS=0
    fi

    # Affichage
    STUDENT="${repo#memory-game-mvc-no-js-}"
    printf "%-20s | Issues: %2d/%2d (%3d%%) | Commits: %3d\n" \
        "$STUDENT" "$CLOSED_ISSUES" "$TOTAL_ISSUES" "$PROGRESS" "$COMMITS"
done

echo "═══════════════════════════════════════════════════"
```

---

## ✅ Checklist finale

### Avant le lancement

- [ ] Template poussé sur GitHub
- [ ] Repository marqué comme "Template"
- [ ] README.md visible et correct
- [ ] 20 issues présentes dans `.github/ISSUE_TEMPLATE/`
- [ ] Assignment créé sur GitHub Classroom
- [ ] Lien d'invitation copié

### Communication

- [ ] Email d'invitation préparé
- [ ] Instructions claires
- [ ] Deadline définie
- [ ] Canal de support configuré

### Suivi

- [ ] Dashboard GitHub Classroom accessible
- [ ] Script de monitoring prêt
- [ ] Disponible pour répondre aux questions

---

## 🎉 C'est prêt !

Le template est maintenant déployé et accessible via GitHub Classroom.

**Les apprenants peuvent commencer dès qu'ils acceptent l'invitation ! 🚀**

---

**Créé le** : 21 novembre 2025
**Organisation** : Promo2025-DWWM-Toulon
**Template** : memory-game-mvc-no-js-template
