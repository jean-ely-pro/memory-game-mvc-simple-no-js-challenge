#!/bin/bash
# Script de déploiement automatique du template sur GitHub

set -e  # Arrêter en cas d'erreur

echo "🚀 Déploiement du template Memory Game MVC (sans JS)"
echo "═══════════════════════════════════════════════════"
echo ""

# Configuration
ORG="Promo2025-DWWM-Toulon"
REPO_NAME="memory-game-mvc-no-js-template"
FULL_REPO="$ORG/$REPO_NAME"
DESCRIPTION="Template Memory Game MVC 100% PHP (sans JavaScript) avec 20 issues pédagogiques"

# Vérifier que gh est installé
if ! command -v gh &> /dev/null; then
    echo "❌ GitHub CLI (gh) n'est pas installé"
    echo "Installez-le depuis https://cli.github.com/"
    exit 1
fi

# Vérifier l'authentification
if ! gh auth status &> /dev/null; then
    echo "❌ Vous n'êtes pas authentifié avec gh"
    echo "Exécutez: gh auth login"
    exit 1
fi

echo "✅ GitHub CLI authentifié"
echo ""

# Confirmer
echo "⚠️  Vous allez créer le repository : $FULL_REPO"
read -p "Continuer ? (o/N) " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Oo]$ ]]; then
    echo "Annulé."
    exit 0
fi

echo ""
echo "📦 Étape 1/4 : Initialisation Git..."

# Vérifier si .git existe déjà
if [ -d ".git" ]; then
    echo "⚠️  Git déjà initialisé"
else
    git init
    echo "✅ Git initialisé"
fi

# Ajouter tous les fichiers
git add .
echo "✅ Fichiers ajoutés"

# Commit
if git diff --staged --quiet; then
    echo "⚠️  Aucun changement à commiter"
else
    git commit -m "Initial commit: Memory Game MVC Template (sans JS) - 20 issues complètes"
    echo "✅ Commit créé"
fi

echo ""
echo "🌐 Étape 2/4 : Création du repository sur GitHub..."

# Vérifier si le repository existe déjà
if gh repo view "$FULL_REPO" &> /dev/null; then
    echo "⚠️  Le repository $FULL_REPO existe déjà"
    read -p "Voulez-vous pousser les changements sur le repository existant ? (o/N) " -n 1 -r
    echo ""

    if [[ $REPLY =~ ^[Oo]$ ]]; then
        git remote add origin "https://github.com/$FULL_REPO.git" 2>/dev/null || true
        git branch -M main
        git push -u origin main --force
        echo "✅ Changements poussés sur le repository existant"
    else
        echo "Annulé."
        exit 0
    fi
else
    # Créer le repository
    gh repo create "$FULL_REPO" \
        --private \
        --source=. \
        --remote=origin \
        --push \
        --description "$DESCRIPTION"

    echo "✅ Repository créé et code poussé"
fi

echo ""
echo "🏷️  Étape 3/4 : Configuration du template..."

# Marquer comme template
gh api "repos/$FULL_REPO" -X PATCH -f is_template=true > /dev/null
echo "✅ Repository marqué comme template"

# Ajouter des topics
gh api "repos/$FULL_REPO/topics" -X PUT -f names[]=php -f names[]=mvc -f names[]=memory-game -f names[]=education -f names[]=github-classroom > /dev/null
echo "✅ Topics ajoutés"

echo ""
echo "✅ Étape 4/4 : Vérification..."

# Vérifier que c'est bien un template
IS_TEMPLATE=$(gh api "repos/$FULL_REPO" --jq '.is_template')

if [ "$IS_TEMPLATE" = "true" ]; then
    echo "✅ Le repository est bien configuré comme template"
else
    echo "❌ Erreur : le repository n'est pas marqué comme template"
    exit 1
fi

# Compter les fichiers
FILE_COUNT=$(gh api "repos/$FULL_REPO/contents" --jq '. | length')
echo "✅ $FILE_COUNT fichiers/dossiers à la racine"

# Vérifier les issues templates
ISSUES_COUNT=$(gh api "repos/$FULL_REPO/contents/.github/ISSUE_TEMPLATE" --jq '. | length')
echo "✅ $ISSUES_COUNT fichiers dans .github/ISSUE_TEMPLATE/"

echo ""
echo "═══════════════════════════════════════════════════"
echo "🎉 Déploiement terminé avec succès !"
echo "═══════════════════════════════════════════════════"
echo ""
echo "🔗 Repository : https://github.com/$FULL_REPO"
echo ""
echo "📋 Prochaines étapes :"
echo "1. Vérifier le repository sur GitHub"
echo "2. Créer un assignment sur GitHub Classroom"
echo "3. Partager le lien d'invitation aux apprenants"
echo ""
echo "📚 Voir DEPLOY-TO-GITHUB.md pour les instructions détaillées"
echo ""
