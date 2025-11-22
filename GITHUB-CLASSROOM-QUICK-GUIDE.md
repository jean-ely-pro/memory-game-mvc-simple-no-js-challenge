# ⚡ GitHub Classroom - Guide Ultra-Rapide

## 🎯 En 5 minutes chrono !

---

## ÉTAPE 1 : Déployer le template (2 min)

### Via le script automatique

```bash
cd "D:\WWW_CDPI\memory\templates-no-js\memory-game-mvc-simple-no-js-clean"

# Rendre le script exécutable (Git Bash)
chmod +x deploy.sh

# Exécuter
./deploy.sh
```

Le script fait tout automatiquement :
- ✅ Init Git
- ✅ Commit
- ✅ Crée le repository sur GitHub
- ✅ Le marque comme template
- ✅ Push le code

### OU Manuellement

```bash
cd "D:\WWW_CDPI\memory\templates-no-js\memory-game-mvc-simple-no-js-clean"

git init
git add .
git commit -m "Initial commit"

gh repo create Promo2025-DWWM-Toulon/memory-game-mvc-no-js-template \
  --private --source=. --push

gh api repos/Promo2025-DWWM-Toulon/memory-game-mvc-no-js-template \
  -X PATCH -f is_template=true
```

---

## ÉTAPE 2 : Créer l'assignment (1 min)

1. **Aller sur** https://classroom.github.com/
2. **Sélectionner** votre classroom
3. **Cliquer** "New assignment"
4. **Remplir** :
   - Title : `Memory Game MVC - 100% PHP`
   - Type : Individual
   - Template : `Promo2025-DWWM-Toulon/memory-game-mvc-no-js-template`
   - ✅ Admin access for students
   - ✅ Feedback pull request
5. **Create assignment**
6. **COPIER** le lien : `https://classroom.github.com/a/XXXXXXXX`

---

## ÉTAPE 3 : Partager aux apprenants (1 min)

### Email court

```
🎮 Projet Memory Game MVC

Lien : https://classroom.github.com/a/XXXXXXXX

Instructions :
1. Cliquer sur le lien
2. Accepter l'assignment
3. Cloner votre repository
4. Lire INSTALLATION.md
5. Créer les issues depuis les templates
6. Commencer par l'issue #1

Deadline : [DATE]

Bon courage ! 🚀
```

---

## ÉTAPE 4 : Suivi (quotidien, 5 min)

### Dashboard web

https://classroom.github.com/ → Votre assignment → Voir la progression

### Dashboard CLI

```bash
# Voir tous les repos créés
gh repo list Promo2025-DWWM-Toulon | grep memory-game-mvc-no-js

# Progression d'un apprenant
gh issue list --repo Promo2025-DWWM-Toulon/memory-game-mvc-no-js-john --state closed
```

---

## ❓ FAQ Ultra-Rapide

**Q : Les issues ne sont pas copiées automatiquement ?**
→ Normal. Les apprenants les créent depuis les templates (ou script Python)

**Q : Comment voir qui a accepté ?**
→ Dashboard GitHub Classroom OU `gh repo list Promo2025-DWWM-Toulon | grep memory`

**Q : Un apprenant n'a pas d'issues ?**
→ Lui demander de les créer : Issues → New Issue → Choisir un template

**Q : Comment créer les issues automatiquement ?**
→ `python create-issues-from-templates.py Promo2025-DWWM-Toulon/memory-game-mvc-no-js-STUDENT`

---

## ✅ Checklist

- [ ] Template déployé sur GitHub
- [ ] Marqué comme "Template repository"
- [ ] Assignment créé sur GitHub Classroom
- [ ] Lien d'invitation copié
- [ ] Email envoyé aux apprenants
- [ ] Dashboard accessible

---

## 🎉 C'est tout !

**Les apprenants peuvent maintenant accepter l'invitation et commencer à coder ! 🚀**

---

**Pour plus de détails :** Voir `DEPLOY-TO-GITHUB.md`
