---
name: "Issue #15 - Tests manuels complets"
about: Tester tous les scénarios du jeu
title: "[TESTS] Tests manuels complets"
labels: tests, phase-7
assignees: ''
---

## 📋 Objectif

Tester toutes les fonctionnalités du jeu pour s'assurer qu'il fonctionne correctement.

## ✅ Scénarios de test

### Test 1 : Démarrage de partie

- [ ] Accéder à `/game/start`
- [ ] Saisir un pseudo
- [ ] Choisir un niveau (easy, medium, hard)
- [ ] Cliquer sur "Commencer"
- [ ] Vérifier redirection vers `/game/play`

### Test 2 : Jeu complet (mode easy)

- [ ] Vérifier l'affichage des 12 cartes
- [ ] Retourner 2 cartes identiques → Restent visibles
- [ ] Retourner 2 cartes différentes → Se cachent
- [ ] Trouver toutes les 6 paires
- [ ] Vérifier redirection vers `/game/end`

### Test 3 : Score et classement

- [ ] Vérifier l'affichage du score final
- [ ] Accéder au classement (`/leaderboard`)
- [ ] Vérifier que le score apparaît
- [ ] Tester les filtres (easy, medium, hard)

### Test 4 : Cookie du pseudo

- [ ] Jouer une partie
- [ ] Retourner sur `/game/start`
- [ ] Vérifier que le pseudo est pré-rempli

### Test 5 : Responsive

- [ ] Tester sur mobile
- [ ] Tester sur tablette
- [ ] Tester sur desktop

### Test 6 : Cas limites

- [ ] Pseudo avec caractères spéciaux
- [ ] Abandonner une partie
- [ ] Rafraîchir la page pendant le jeu

## 📝 Bugs à corriger

Noter tous les bugs trouvés et les corriger.

---

**Prochaine étape :** Issue #16 - Sécurité et validation
