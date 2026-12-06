# Content Mastery Cohort 9

Single-page React and Vite landing page for Content Mastery Academy Cohort 9. Supplied media is copied to `public/images`; the source files in Downloads remain untouched. Large founder, facilitator, and gallery photo copies were resized/compressed for web delivery; the seven testimonial graphics remain original.

## Open the packaged site on Windows

1. Extract the complete ZIP file.
2. Double-click Start Site.bat. It opens the site in your browser.
3. Keep the launcher window open while browsing. Press Ctrl+C in that window to stop the local server.

Opening dist/index.html directly as a file will show a blank page because browsers block the app's JavaScript modules from ile:// URLs.

## Run locally

```sh
npm ci
npm run dev
```

Vite prints the local URL after startup. Create a production build with `npm run build`; the deployable files are written to `dist/`. Preview that build locally with `npm run preview`.

## Cloudflare Pages

Connect this project repository in Cloudflare Pages and use:

- Framework preset: **React (Vite)**
- Build command: `npm run build`
- Build output directory: `dist`
- Root directory: repository root

The output matches Cloudflare's current React (Vite) Pages build configuration. Deployment has not been performed.

## Where to edit programme details

- `src/site.jsx`: deadline and early-bird cutoff (`CFG`), account/WhatsApp destinations, course list, facilitator data, benefits, gallery order, testimonial order, and founder story.
- `index.html`: title, description, favicon, and social preview metadata.
- `public/images/`: site copies of the official logo, flyer, corrected hero PNG, portraits, gallery, and testimonials. Preserve the existing filenames and extension casing when replacing files.
- `src/style.css`: brand colours, type, responsive layouts, and motion.

## Publication details

- Training duration is confirmed as six weeks, matching the supplied dates of 4 January–14 February 2027.
- Early bird registration closes 25 December 2026 at 23:59:59 WAT.
- The registration countdown closes provisionally at 23:59:59 WAT on 4 January 2027.
- Payment details and permission to use the testimonial graphics were supplied.

The page uses WAT (`+01:00`) for the price cutoff and countdown. The website domain is intentionally unset.

