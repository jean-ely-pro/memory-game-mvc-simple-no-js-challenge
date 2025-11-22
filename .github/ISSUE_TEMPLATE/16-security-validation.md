---
name: "Issue #16 - Sécurité et validation"
about: Vérifier et améliorer la sécurité de l'application
title: "[SECURITY] Sécurité et validation"
labels: security, phase-7
assignees: ''
---

## 📋 Objectif

Vérifier que l'application respecte les bonnes pratiques de sécurité.

## ✅ Checklist sécurité

### Protection XSS

- [ ] Tous les `echo` utilisent `htmlspecialchars()`
- [ ] Vérifier dans toutes les vues

### Protection SQL Injection

- [ ] Toutes les requêtes utilisent des requêtes préparées
- [ ] Vérifier dans tous les modèles

### Validation des entrées

- [ ] Validation du pseudo (longueur, caractères)
- [ ] Validation de la difficulté (enum)
- [ ] Validation des card_id (entiers)

### Sessions sécurisées

- [ ] `session_start()` appelé
- [ ] Session regeneration après login (optionnel ici)

### Fichiers sensibles

- [ ] `.env` dans `.gitignore`
- [ ] Pas de credentials en dur dans le code

## 📝 Améliorations suggérées

- [ ] Limiter le taux de requêtes (rate limiting)
- [ ] Logger les erreurs
- [ ] HTTPS en production

---

**Prochaine étape :** Issue #17 - Documentation finale
