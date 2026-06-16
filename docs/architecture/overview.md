# Architecture Overview

> Stack and topology to be decided in Phase 2 (ADR-0002).

## Candidates being considered
- Static site generator (Hugo / Astro) on Cloudflare Pages or S3+CloudFront
- Headless CMS + static frontend (Strapi / Decap)
- Django (reuse existing experience)
- Hybrid: static blog + Django for comments/auth

## Deciding factors
- Time-to-MVP
- Comments with social login
- SEO with IDN domain (.бел)
- Hosting cost
- Future course platform fit