# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Users

Recruiters, engineering leads, and technical peers in iOS/macOS, software engineering, and game development evaluating Igor Morais do Amaral's shipped apps, ongoing builds, and engineering background.

## Product Purpose

Present Igor Amaral's real software, Apple-platform apps, university engineering projects, and GameLab UERJ collaborations in a fast, maintainable, bilingual (PT-BR / EN) site compiled from Swift + Vapor and shipped statically to GitHub Pages (`igor-mrs.github.io`), with real projects leading from the first viewport and GSAP motion guiding reading flow.

## Positioning

A portfolio built in Swift + Vapor itself (matching the developer's primary Apple/Swift craft), backed directly by versioned JSON data files (`Data/projects.json`, `Data/profile.json`), pairing App Store products (Munim, Reuni) and Swift Playgrounds work (PlayMood) with Godot game development (Ciclo Infinito, Loot & Lunch, Cipher Protocol) and hardware/systems engineering (INT fire-prevention, UERJ Avalia).

## Operating Context

- Local development runs via Vapor (`swift run`), reading `Data/projects.json` and `Data/profile.json` on disk.
- Production deploys via GitHub Actions (`swiftc -O -DSTATIC_EXPORT_ONLY`) generating static HTML/CSS/JS into `dist/` for GitHub Pages (`igor-mrs.github.io`).
- Three dedicated routes (`/`, `/projetos/`, `/sobre/`, plus `/en/` equivalents) and `/api/projects`.
- Content additions happen strictly through `Data/projects.json` and `Data/profile.json` without rewriting Swift templates.

## Capabilities and Constraints

- Bilingual support (`pt` default, `en` alternate), persistent Dark/Light theme switching, status filtering on `/projetos/` (`all`, `wip`, `live`), and GSAP-driven motion choreography with `prefers-reduced-motion` support.
- Real projects and facts only — no invented metrics, testimonials, or fictional projects.
- Projects without dedicated icons (`UERJ Avalia`, `INT`, `Flappy Bird`, `Cipher Protocol`, `AlphaDownloadManager`) remain text/typographic entries unless real assets are added.

## Brand Commitments

- Name & handle: Igor Amaral (`Igor Morais do Amaral`), `@igor-mrs`.
- Signature tagline: `iOS Developer {em construção} · Software Engineer {em construção} · Engenharia de Computação - UERJ` (and EN equivalent).
- Authentic first-person Portuguese/English copy, including the `// sobre mim` block from Igor's GitHub README.
- Tone constraint: sharp, restrained, grounded engineering voice — explicitly not "woke", kitschy, pastel/rainbow, or generic AI template fluff.

## Evidence on Hand

- Real data files: `Data/profile.json`, `Data/projects.json`.
- Real assets: `Public/images/playmood-icon.png`, Munim & Reuni App Store icons/URLs, Ciclo Infinito & Loot & Lunch itch.io icons/URLs, GitHub avatar (`avatars.githubusercontent.com/u/72419124?v=4`).
- Real experience: Apple Developer Academy | PUC-Rio (`fev/2026 – atual`), GameLab UERJ — Iniciação à Docência (`jul/2026 – atual`), INT (`mar/2025 – fev/2026`), IA.UERJ (`abr/2024 – jan/2025`), Nasajon (`fev/2023 – ago/2023`), Energilétrica (`dez/2021 – mai/2022`).
- Real education: UERJ Electrical Engineering — Systems & Computing (`ago/2023 – atual`), CEFET/RJ UnED Nova Iguaçu Technical High School in Telecommunications (`2019 – 2022`).

## Product Principles

- Real work leads before biography: shipped apps and active builds appear immediately on arrival.
- Projects are projects: unified project index filtered by build status (`wip` vs `live`), never artificially split by Apple vs non-Apple.
- Data-driven simplicity: updating JSON updates both the Vapor server and the exported static site.
- Restraint with craft: purposeful GSAP motion that clarifies hierarchy and scroll flow without gimmicks or visual noise.
