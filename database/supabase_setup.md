# âï¸ Configuration Supabase - OBLIGATOIRE

## ð¥ àtape 1: Désactiver la confirmation email

Par défaut, Supabase exige que les utilisateurs confirment leur email. Pour le développement :

### Dans Supabase Dashboard :

1. **Aller à ** : https://app.supabase.com
2. **Sélectionner votre projet**
3. **Cliquer sur** : âï¸ **Settings** (en bas à  gauche)
4. **Cliquer sur** : **Auth** dans le menu
5. **Descendre à ** : **Email Auth**
6. **DàCOCHER** : â **Enable email confirmations**
7. **Cliquer** : **Save**

â ï¸ **C'est OBLIGatoire sinon le script Python ne pourra pas connecter les users automatiquement !**

---

## ð àtape 2: Activer le Service Role Key

Le script Python utilise la **SERVICE ROLE KEY** pour créer des utilisateurs.

### Vérifier que c'est activé :

1. **Aller à ** : âï¸ **Settings** â **API**
2. **Section** : **Project API keys**
3. **Vérifier** : La clé `service_role` existe
4. **Copier** : Cette clé dans votre fichier `.env`

â ï¸ **NE JAMAIS utiliser cette clé dans le code frontend (HTML/JS) !**

---

## ð§ àtape 3: Configurer les templates d'email (Optionnel)

Si vous voulez activer la confirmation email plus tard :

1. **Aller à ** : âï¸ **Settings** â **Auth** â **Email Templates**
2. **Modifier** : Le template "Confirm signup"
3. **Personnaliser** : Avec le logo et les couleurs de ACADEMIE MARILOU

---

## ð àtape 4: Configurer les providers d'authentification

### Email/Password (Déjà  activé par défaut)

â Email et mot de passe sont déjà  activés

### Google OAuth (Optionnel - Pour plus tard)

1. **Aller à ** : âï¸ **Settings** â **Auth** â **Providers**
2. **Cliquer sur** : **Google**
3. **Activer** : Toggle ON
4. **Configurer** : OAuth credentials depuis Google Cloud Console

---

## ðï¸ àtape 5: Vérifier que la database est prête

### Exécuter les fichiers SQL dans l'ordre :

Dans **Supabase SQL Editor** :

```
1. â 01_schema.sql       - Créer les tables
2. â 02_rls_policies.sql - Sécurité RLS
3. â 03_functions.sql    - Fonctions
4. â 04_triggers.sql     - Triggers
5. â 05_seed.sql         - Données de test
```

### Vérifier que tout est créé :

```sql
-- Dans SQL Editor, exécuter :
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public'
ORDER BY table_name;
```

Vous devriez voir 18 tables.

---

## ð àtape 6: Créer les comptes utilisateurs

### Option A: Script Python (RECOMMANDà)

```bash
cd database
python create_all_users.py
```

**Le script va :**
- â Créer 26 comptes dans Supabase Auth
- â Créer les profiles dans la database
- â Lier teachers et students
- â Afficher un résumé

### Option B: Manuellement dans le Dashboard

1. **Aller à ** : **Authentication** â **Users**
2. **Cliquer sur** : **Add user** â **Create new user**
3. **Remplir** : Email et mot de passe
4. **COCHER** : â **Auto Confirm User** (IMPORTANT!)
5. **Créer** : Les 26 comptes un par un

---

## â àtape 7: Tester la connexion

### 1. Tester avec le script Python

```bash
python create_all_users.py
```

Résultat attendu :
```
â Admin créé avec succès!
â Prof créé: Jean Baptiste
â Marie Pierre - 6ème Année Fondamentale
...
â CRàATION TERMINàE !
```

### 2. Tester le login sur le site

1. **Ouvrir** : http://localhost:8080/pages/login.html
2. **Sélectionner** : Un rôle (àlève/Professeur/Admin)
3. **Entrer** : 
   - Admin: `admin@gwa.ht` / `Admin@2024!`
   - Prof: `jean.baptiste@gwa.ht` / `Prof@2024!`
   - Student: `etudiant1@gwa.ht` / `Student@2024!`
4. **Cliquer** : **Se connecter**

### 3. Vérifier dans Supabase

1. **Aller à ** : **Authentication** â **Users**
2. **Vous devriez voir** : 26 utilisateurs
3. **Aller à ** : **Table Editor** â **profiles**
4. **Vous devriez voir** : 26 profiles avec rôles

---

## â Problèmes courants

### Erreur: "Email not confirmed"

**Cause**: La confirmation email est activée

**Solution**:
1. âï¸ Settings â Auth â Email Auth
2. DàCOCHER "Enable email confirmations"
3. Save
4. Supprimer les users créés
5. Relancer le script Python

---

### Erreur: "Invalid API key"

**Cause**: Mauvaise clé dans .env

**Solution**:
1. âï¸ Settings â API
2. Copier la **service_role** key (pas l'anon key!)
3. Mettre à  jour le fichier `.env`
4. Relancer le script

---

### Erreur: "relation does not exist"

**Cause**: Les tables SQL ne sont pas créées

**Solution**:
1. Exécuter `01_schema.sql` dans SQL Editor
2. Puis `02_rls_policies.sql`
3. Puis `03_functions.sql`
4. Puis `04_triggers.sql`
5. Puis `05_seed.sql`
6. Enfin relancer le script Python

---

### Erreur: "duplicate key"

**Cause**: Les comptes existent déjà 

**Solution**:
- C'est normal ! Le script va les ignorer
- Pour recommencer from scratch, supprimer tous les users dans Auth Dashboard

---

## ð Sécurité pour la Production

â ï¸ **AVANT de mettre en production :**

1. **Réactiver** la confirmation email
2. **Changer** tous les mots de passe par défaut
3. **Utiliser** des mots de passe forts
4. **Activer** 2FA (Two-Factor Authentication)
5. **NE JAMAIS** exposer la SERVICE ROLE KEY dans le frontend
6. **Configurer** les rate limits
7. **Activer** les logs d'audit

---

## ð Besoin d'aide ?

Si vous rencontrez des problèmes :

1. Vérifier la console dans le navigateur (F12)
2. Vérifier les logs dans Supabase Dashboard
3. Vérifier que tous les fichiers SQL ont été exécutés
4. Vérifier le fichier `.env` a les bonnes clés

---

**â Une fois ces étapes complétées, votre plateforme est prête !**
