---
name: "Issue #20 - Déploiement et mise en production"
about: Préparer l'application pour la production
title: "[DEPLOY] Déploiement"
labels: deployment, production
assignees: ''
---

## 📋 Objectif

Préparer l'application pour un déploiement en production.

## ✅ Checklist de déploiement

### Sécurité

- [ ] `.env` configuré pour la production
- [ ] Credentials sécurisés
- [ ] HTTPS activé
- [ ] Erreurs PHP masquées (`display_errors = Off`)

### Performance

- [ ] Opcache activé
- [ ] Compression Gzip
- [ ] Cache des assets (CSS, images)

### Configuration serveur

- [ ] Apache/Nginx configuré
- [ ] PHP 8.0+ installé
- [ ] MySQL/MariaDB configuré
- [ ] Composer dependencies installées (sans dev)

### Tests en production

- [ ] Tester toutes les fonctionnalités
- [ ] Vérifier les performances
- [ ] Tester sur différents navigateurs

## 🚀 Plateformes de déploiement

### Hébergement gratuit

- **Heroku** : https://www.heroku.com/
- **Railway** : https://railway.app/
- **Render** : https://render.com/

### Hébergement payant

- **OVH** : Hébergement PHP classique
- **DigitalOcean** : VPS avec plus de contrôle
- **AWS** : Solution professionnelle

## 📝 Instructions de déploiement

1. Configurer le serveur
2. Cloner le repository
3. Installer les dépendances : `composer install --no-dev`
4. Configurer `.env`
5. Importer la BDD
6. Tester l'application

---

🎉 **Félicitations ! Votre jeu Memory MVC est complet !** 🎉
