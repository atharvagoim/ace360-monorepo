# ACE360 monorepo

## Quick start (view all 5 projects)
Needs only Node.js 18+. Then either **double-click `start.bat`** (Windows) / `start.command` (Mac), or in a terminal in this folder:
```bash
npm start
```
Your browser opens http://localhost:4000. See `START_HERE.txt`.

Five assignment projects and one deployable preview site, in a single repo.

```
ace360/
├── apps/
│   ├── nextjs/     SofaLiving — Next.js 15 site            (deploys to Vercel as-is)
│   ├── flutter/    SofaLiving — Flutter app                (web build is served by the hub)
│   ├── laravel/    Product Management — Laravel 12         (needs a PHP host; preview in hub)
│   ├── php/        Sanitorium Dental Clinic — PHP          (needs a PHP host; preview in hub)
│   └── shopify/    Urban Threads — Shopify theme + CSV     (runs inside Shopify; screenshots in hub)
├── hub/            Static site with all five previews + downloads  → this is what you deploy
│   ├── vercel.json
│   └── public/     index.html, nextjs/ flutter/ laravel/ php/ shopify/ downloads/
├── scripts/
│   ├── build-previews.mjs   regenerates hub/public/<project>/ from apps/<project>/
│   └── preview-src/         small shims used by the Laravel and PHP previews
└── package.json
```

## Deploy on Vercel (two projects from one repo)

Push this repo to GitHub, then in Vercel choose **Add New → Project** and import it twice.

### 1. The hub — all five previews and the downloads
| Setting | Value |
|---|---|
| Root Directory | `hub` |
| Framework Preset | Other |
| Build / Install command | leave empty (`hub/vercel.json` already sets them) |
| Output Directory | `public` (also set in `vercel.json`) |

This is the page to share. It is plain static files, so there is nothing to build and it can't fail on Vercel.

### 2. (Optional) The real Next.js app on its own URL
| Setting | Value |
|---|---|
| Root Directory | `apps/nextjs` |
| Framework Preset | Next.js (auto-detected) |
| Build / Install | defaults (`npm install`, `next build`) |

## What can and can't run on Vercel
| Project | On Vercel | Why |
|---|---|---|
| Next.js | Full app (project 2) and a static export in the hub | Native support |
| Flutter | Web build inside the hub | The Flutter SDK isn't available at Vercel build time, so the web build is committed |
| Laravel | Preview in the hub: Add / Edit / Delete / filters run in the browser, nothing is saved | Vercel has no PHP runtime or database |
| PHP | Preview in the hub: the form validates but doesn't save | Same |
| Shopify | Screenshots | Liquid themes only render inside Shopify |

To run Laravel or PHP for real, use a PHP host (Railway, Render, Fly.io, or ordinary shared hosting) and keep the Vercel hub for previews.

## Run things locally
```bash
npm start                # the hub on http://localhost:4000
npm run dev:nextjs       # Next.js app on http://localhost:3000

cd apps/laravel && composer install && cp .env.example .env && php artisan key:generate \
  && touch database/database.sqlite && php artisan migrate --seed && php artisan serve
cd apps/php && php -S localhost:8000
cd apps/flutter && flutter pub get && flutter run -d chrome
```
The Shopify steps are in `apps/shopify/README.md`.

## Updating the previews
The previews in `hub/public/` are committed. After you change a project in `apps/`, regenerate its preview and commit the result:
```bash
npm run previews:nextjs     # Node
npm run previews:php        # PHP 8+
npm run previews:laravel    # PHP 8.2+ and Composer
npm run previews:flutter    # Flutter SDK
npm run previews            # all four
```
The Shopify previews are three screenshots in `hub/public/shopify/`; replace them by hand.

## Downloads
`hub/public/downloads/` holds each project's zip, each assignment PDF, and `ACE360_All_Projects.zip`. The hub links to them. If you edit a project, the zips there are the original submissions and won't change by themselves.
