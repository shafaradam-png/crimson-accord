# Crimson Accord Command Centre

Mobile-friendly static starter for the Crimson Accord Warhammer 40,000 archive.

Includes a crimson/black/gold command-centre design, separate Blood Hunters, Rainbow Wardens and Death Company identity, seeded miniature records, the 50-paint inventory, painting recipes, and sections for wishlist, battles and gallery.

## Important status
This is an initial front-end starter. Records currently use browser local storage, so changes are local to that browser. Supabase schema is supplied separately but is not yet connected. Private owner authentication, cross-device persistent database sync, photo storage, and AI-mediated updates must be configured before treating it as a production site. Never place a Supabase secret/service-role key in browser code.

## Vercel
Import this repository, set Framework Preset to Other, Root Directory to `./`, leave build command blank, and deploy the root `index.html` as a static site.
