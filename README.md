# Crimson Accord Command Centre

Mobile-friendly Crimson Accord archive, deployed as a static site on Vercel and backed by Supabase.

## Features
- Public, live archive for the miniature collection, chapter assignments, paint inventory, painting recipes, battles, wishlist and gallery.
- Supabase persistence: edits sync across devices rather than remaining in browser local storage.
- Owner-only editing through Supabase passwordless email sign-in.
- Public gallery images in the `crimson-gallery` storage bucket.
- Responsive dark crimson, black, gold, pink and purple design.

## Data and security
The production app uses the existing `models`, `chapters`, `paints` and `battles` tables, plus `wishlist`, `gallery`, `painting_recipes` and an `app_owners` allowlist. Row-level security is enabled. Anonymous visitors can read the archive; writes are restricted to the allowlisted authenticated owner. The browser contains only the Supabase publishable key. Never place a service-role or secret key in client code.

The owner allowlist is the verified GitHub account email for the repository owner. Owner sign-in sends a magic link to that address. The link returns to the website; Supabase Auth's Site URL / Redirect URLs should include the production Vercel domain if it is not already configured.

## Deployment
Vercel is connected to this GitHub repository. Commits to `main` should trigger a production deployment. The site is a static `index.html`; no build command is required.
