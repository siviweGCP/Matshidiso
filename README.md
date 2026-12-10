# CCA Matshidiso Burial Society – National Rollout Portal

A responsive static website designed for GitHub Pages, with a public information portal and a Supabase-backed administrator area.

## What's included
- `index.html`: public website.
- `admin.html`: administrator sign-in and editing screens.
- `assets/`: CCA flyer artwork, extracted emblem crop, CSS and JavaScript.
- `data/`: starter JSON records for local preview/fallback.
- `documents/`: original uploaded two-page flyer/product schedule PDF.
- `supabase-setup.sql`: database schema, row-level security policies and initial records.
- `assets/js/config.js`: Supabase project URL and anon key configuration.

## Important: secure administrator editing
GitHub Pages is static hosting and cannot securely process administrator passwords or persist shared edits by itself. The admin area therefore uses Supabase Auth and Postgres. Do not put a Supabase `service_role` key in this repository. The browser may use only the project's public anon key, with Row Level Security enabled.

The SQL in this repository uses an `admin_users` allow-list table. Only Auth users whose UUID is explicitly added to this table can write portal records. Public visitors can read published public information, but task records are not publicly readable.

## Setup Supabase
1. Create a Supabase project at https://supabase.com/.
2. Open **SQL Editor** and run the complete `supabase-setup.sql` file.
3. In **Authentication → Users**, create accounts for the approved portal administrators. Disable public sign-up if it is enabled; do not offer open registration.
4. In **Project Settings → API**, copy the Project URL and the `anon` / publishable key.
6. Edit `assets/js/config.js` and replace `YOUR_SUPABASE_PROJECT_URL` and `YOUR_SUPABASE_ANON_KEY`.
7. In Supabase Authentication URL Configuration, add your GitHub Pages URL to the allowed Site URL / Redirect URLs.
8. Test administrator sign-in and verify that a signed-out visitor cannot insert, update or delete database records.

## Publish on GitHub Pages
1. Create a GitHub repository, for example `cca-matshidiso-national-rollout`.
2. Upload all files and folders from this project to the repository root.
3. Commit the changes.
4. In repository **Settings → Pages**, choose **Deploy from a branch**, select `main` and `/ (root)`, then Save.
5. Wait for GitHub Pages to publish. Your public website will be at `https://YOUR-USERNAME.github.io/REPOSITORY-NAME/`.
6. Test the public page and `/admin.html`.

## Updating the portal
- After Supabase is configured, administrators sign in at `/admin.html`.
- Update a region's coordinator, trainer, onboarding/training/launch dates, venue, status and progress.
- Publish announcements and add tasks from the admin page.
- Policy documents and other files can be added to `documents/` and linked through the documents table / public document list. Do not upload confidential membership data to a public GitHub repository.
- The `data/*.json` files are starter data for local preview. With Supabase configured, the public website reads the live database.

## Policy accuracy
The supplied PDF is a two-page marketing flyer/product schedule. It is included as supplied and is not represented as the complete policy contract. The website deliberately avoids retyping the detailed premium matrix where the small flyer artwork may be difficult to read. Upload the complete approved policy wording and current approved schedule when available.

## Privacy and operational controls
- Keep the GitHub repository public only for approved public assets and non-confidential information.
- Never upload member names, identity numbers, banking details, claim records or private attendance registers to this public repository.
- Use individual administrator accounts and strong passwords. Remove access promptly when a person leaves the project.
- Review the Supabase RLS policies before launch. The included baseline permits authenticated users to edit all portal tables, so only approved admin accounts should exist.
- Back up the Supabase database regularly.

## Known limitations / next enhancements
The first build includes region editing, task creation/deletion and announcement publishing. Milestone and document management can be added to the admin UI in a later iteration. File uploads are not implemented; add approved public documents to the repository or configure a private Supabase Storage bucket with access policies.
