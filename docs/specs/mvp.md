# MVP Specification

**Phase:** 3 — MVP Scope  
**Date:** 2026-06-16  
**Decider:** @drendov

## Goal
Launch a production-ready bilingual blog on Django + Wagtail that supports publishing and discoverability while minimizing feature scope to hit 6-month metrics (12 posts, 1k visits). English is the default language; Russian is a secondary localized section.

## v1.0 Feature List (MVP)

### Core Authoring & Publishing
- [ ] Wagtail admin interface with RU + EN language support
- [ ] Blog post content type with title, slug, body, excerpt, publish date, featured image
- [ ] Automatic slug generation (ASCII-safe, no Cyrillic in URLs)
- [ ] Scheduled publish (post can be written but hidden until publish date)
- [ ] Draft/Published state management

### Content Organization
- English is the default language served at the site root (`/`); Russian is served under the `/ru/` prefix
- Content pillars as taxonomies for v1.0: Architecture, Architect-Manager, Automation, Career
- Post listing page per language and per pillar
- Breadcrumb navigation (Home > Pillar > Post; Russian pages prefixed with `/ru/`)

### SEO & Discovery
- Meta title, meta description, og:image on every post
- Sitemap.xml generation (both languages)
- robots.txt with allow crawl rules
- Structured data (JSON-LD) for BlogPosting schema
- Canonical URLs and `hreflang` tags linking each post to its other-language equivalent
- Mobile-responsive design (mobile-first CSS)

### Email & Engagement
- [ ] Email signup form (footer + sidebar)
- [ ] Integration: Mailchimp or Substack API for list capture
- [ ] Privacy notice: GDPR-compliant disclosure
- [ ] No comments for MVP (planned in v2.0)

### Operations
- [ ] Docker Compose setup (web + postgres + caddy)
- [ ] Daily automated PostgreSQL backup (local volume + retention)
- [ ] Health check endpoint (`GET /health`) designed to double as the container liveness probe (checks app + DB connectivity, returns 200/503)
- [ ] Basic structured logging (Django logging to stdout, picked up by container)
- [ ] Environment config via .env (DB, email API key, Cloudflare settings)
- [ ] Local development guide for running and debugging the stack (see `docs/runbooks/local-dev.md`)

### Design & Frontend
- [ ] Tailwind CSS as the MVP styling framework, using only the minimal utility classes needed
- [ ] Light theme only — no dark theme, no gradients
- [ ] Custom, neutral styling that avoids generic AI-generated template aesthetics (no purple/violet accents, no glassmorphism, no oversized hero gradients)
- [ ] Readable typography and content-first layout optimized for long-form articles

### Performance & Security
- [ ] HTTPS enforced (TLS via Cloudflare + Caddy origin cert)
- [ ] Gzip + Brotli compression on text assets
- [ ] Static file collection and CDN caching headers
- [ ] CSRF protection on forms
- [ ] Rate limiting on email signup endpoint
- [ ] Admin password protected (no public access)

## v2.0 Features (Post-MVP)

- [ ] Add two optional pillars to taxonomy: AI-Native and Minecraft Lab
- [ ] Social comments (Disqus or native Wagtail comments)
- [ ] "Recommended reading" sidebar (related posts by pillar)
- [ ] Advanced search (full-text across both languages)
- [ ] Newsletter integration (schedule auto-emails for new posts)
- [ ] Author bio + social links
- [ ] Reading time estimate
- [ ] Syntax highlighting for code blocks
- [ ] Social sharing buttons

## Risks & Mitigations

| Risk | Impact | Mitigation |
|---|---|---|
| Wagtail learning curve delays first post | HIGH | Allocate 2 weeks for admin/publish workflow tutorial before content starts. Create one test post end-to-end. |
| Email API integration fails at launch | MEDIUM | Test Mailchimp API key setup in staging before go-live. Have fallback: manual CSV export. |
| Database restore untested | HIGH | Run full backup → restore drill 1 week before launch. Document restore procedure in runbook. |
| Time budget (4h/week) underestimated | MEDIUM | First 2 weeks: 6h/week for setup. Months 2–6: stabilize at 4h/week. Track actual vs planned. |
| Cymraig IDN domain SEO issues (partially mitigated in Discovery) | LOW | Monitor first month Google Analytics for indexing. If poor, evaluate ASCII redirect strategy. |
| Caddy/VPS ops learning curve | MEDIUM | Deploy to staging VPS first. Keep runbooks in `docs/runbooks/` for restart, log inspection, backup. |
| Static asset cache invalidation | LOW | Use content hash in filenames (Django Whitenoise handles this). Cache-bust CSS/JS on each deploy. |

## Definition of Done (v1.0)

- [ ] All MVP features implemented and tested in staging
- [ ] First 3 blog posts written and published (across at least 3 pillars, English-first)
- [ ] Database backup + restore drill passed
- [ ] DNS and TLS verified working
- [ ] Google Search Console claim + sitemap submission
- [ ] Email signup captures at least 10 test subscribers
- [ ] First deploy to production VPS
- [ ] Monitoring/health checks passing
- [ ] Documentation in `docs/runbooks/` for common ops tasks
- [ ] README.md updated with deploy/local setup instructions
- [ ] GitHub issues for v2.0 features created and prioritized

## Success Metrics (6 months)

- Published: 12 posts (2 posts/month)
- Traffic: 1,000 monthly visitors
- Email: 50+ subscribers
- Consulting: 1+ inbound inquiry
