# ð Créer Tous les Comptes en UNE SEULE COMMANDE

## ð Méthode 1: Script Python (RECOMMANDà - Automatique)

### àtape 1: Installer les dépendances

```bash
cd database
pip install supabase python-dotenv
```

### àtape 2: Configurer le fichier .env

```bash
# Copier le fichier exemple
cp .env.example .env

# àditer .env et ajouter vos clés Supabase
```

**Où trouver vos clés Supabase :**
1. Aller sur https://app.supabase.com
2. Sélectionner votre projet
3. Aller dans **Settings** (âï¸) â **API**
4. Copier :
   - **Project URL** â `SUPABASE_URL`
   - **service_role key** (secret!) â `SUPABASE_SERVICE_ROLE_KEY`

### àtape 3: Exécuter le script

```bash
python create_all_users.py
```

**â¨ C'est tout ! Le script va créer automatiquement :**
- â 1 compte Admin
- â 5 comptes Professeurs
- â 20 comptes àtudiants
- â Tous les profiles dans la base de données
- â Tous les teachers et students liés

### Résultat attendu :

```
============================================================
ð ACADEMIE MARILOU - CRàATION DES COMPTES
============================================================

ð¨âð¼ CRàATION DE L'ADMINISTRATEUR...
   ð§ admin@gwa.ht
   â Admin créé avec succès!

ð¨âð« CRàATION DES PROFESSEURS...
   ð§ jean.baptiste@gwa.ht
   â Prof créé: Jean Baptiste
   ð§ marie.louis@gwa.ht
   â Prof créé: Marie Louis
   ... (5 profs au total)

ð CRàATION DES àTUDIANTS...
   ð§ etudiant1@gwa.ht (6ème Année Fondamentale)
   â Marie Pierre - 6ème Année Fondamentale
   ... (20 étudiants au total)

============================================================
â CRàATION TERMINàE !
============================================================
   ð¨âð¼ Admins: 1
   ð¨âð« Professeurs: 5
   ð àtudiants: 20/20
```

---

## ð Méthode 2: SQL (Semi-automatique)

Si vous ne voulez pas utiliser Python, vous pouvez utiliser le fichier SQL :

### àtape 1: Créer les users dans Supabase Dashboard

Aller sur **Authentication** â **Users** â **Add user** et créer manuellement les 26 users.

### àtape 2: Exécuter le script SQL

```sql
-- Dans Supabase SQL Editor, exécuter :
06_create_all_accounts.sql
```

Ce script va automatiquement :
- â Lier les users Auth aux profiles
- â Créer les teachers avec spécialisations
- â Créer les students avec classes
- â Afficher un résumé

---

## ð Identifiants après création

### Admin
- **Email:** admin@gwa.ht
- **Mot de passe:** Admin@2024!

### Professeurs (5)
- **Emails:** jean.baptiste@gwa.ht, marie.louis@gwa.ht, etc.
- **Mot de passe:** Prof@2024! (pour tous)

### àtudiants (20)
- **Emails:** etudiant1@gwa.ht à  etudiant20@gwa.ht
- **Mot de passe:** Student@2024! (pour tous)

---

## ð§ª Tester le login

Après création des comptes :

1. Ouvrir : http://localhost:8080/pages/login.html
2. Sélectionner un rôle (àlève/Professeur/Admin)
3. Entrer l'email et mot de passe
4. Cliquer "Se connecter"

---

## â Problèmes courants

### Erreur: "SUPABASE_SERVICE_ROLE_KEY requis"
**Solution:** Créer le fichier `.env` avec la SERVICE ROLE KEY (pas l'anon key!)

### Erreur: "relation 'profiles' does not exist"
**Solution:** Exécuter `01_schema.sql` d'abord

### Erreur: "duplicate key value violates unique constraint"
**Solution:** Les comptes existent déjà , c'est normal! Le script les ignorera.

### Erreur: "Classe non trouvée"
**Solution:** Exécuter `05_seed.sql` d'abord pour créer les classes

---

## ðï¸ Tout supprimer et recommencer

Si vous voulez recommencer from scratch :

```sql
-- Dans Supabase SQL Editor :

-- Supprimer tous les users Auth (via Dashboard)
-- Supprimer les données
DELETE FROM public.students;
DELETE FROM public.teachers;
DELETE FROM public.profiles;

-- Puis relancer le script
```

---

**ð Une fois les comptes créés, votre plateforme est prête !**
