# Azɔ̌ — freelances d'Afrique

Site de la plateforme Azɔ̌ (« travail » en fon) : trouver des freelances vérifiés partout en Afrique.

- `index.html` : le site public (FR / EN)
- `admin.html` : la page de validation des talents
- `supabase.js` : bibliothèque Supabase (v2.45.4) utilisée par les deux pages

Les données (comptes, justificatifs, devis) sont dans Supabase.

## Appli Android

- `app/azo.apk` : l'appli Android signée, téléchargeable depuis le site (lien « Appli Android (APK) »).
- `android/` : le code de l'appli (plein écran sur le site, choix de fichiers pour l'inscription, liens WhatsApp ouverts dans WhatsApp, bouton retour, page « pas de connexion »).
- `.github/workflows/android.yml` : construit l'appli gratuitement sur GitHub et l'essaie sur un émulateur Android ; résultats sur la branche `android-build`.
- La clé de signature n'est **pas** sur GitHub : elle est gardée dans la base Supabase (schéma privé, table `private.app_secrets`). Sans elle, impossible de publier des mises à jour de l'appli.
- Le contenu de l'appli, c'est le site : chaque mise à jour du site apparaît tout de suite dans l'appli, sans réinstaller.
