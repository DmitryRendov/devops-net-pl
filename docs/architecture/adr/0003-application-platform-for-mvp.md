# 3. Application platform for MVP

- Status: accepted
- Date: 2026-06-16
- Deciders: @drendov

## Context and Problem Statement
With infrastructure baseline defined in ADR-0002, we need a concrete application
platform decision for MVP that supports bilingual publishing (RU/EN), strong SEO,
low operational overhead on VPS, and a clean migration path to AWS ECS/EKS.

The platform must support fast authoring through familiar tooling and avoid custom
CMS work during MVP.

## Decision Drivers
- Fast time-to-content for a solo founder
- Familiar developer experience (Django-first)
- Reliable multilingual content model and SEO metadata
- Production-ready persistence and backup strategy from day one
- Minimum viable observability without enterprise overhead

## Considered Options
- Django + custom models/admin
- Django + Wagtail CMS
- Static frontend + separate headless CMS

## Decision Outcome
Chosen option: **"Django + Wagtail + PostgreSQL, with object storage-ready media,
daily backups, and a lightweight observability baseline"**, because it minimizes
custom CMS work while staying aligned with existing skills and deployment plans.

### Platform Baseline
- Framework: Django as core web framework.
- CMS layer: Wagtail for page/content management via admin UI.
- Database: PostgreSQL in all environments (including MVP).
- Runtime: Containerized services compatible with Docker Compose on VPS and future
  ECS/EKS deployment.

### Content and Storage Baseline
- Language strategy: separate Russian and English content sections.
- Static assets: collected and served via origin proxy/CDN path.
- Media assets: store on mounted volume initially; keep storage abstraction
  compatible with S3-style backends for later migration.

### Backup and Recovery Baseline
- Database backups: automated daily PostgreSQL dumps with retention policy.
- Media backups: scheduled snapshot/rsync backup with retention policy.
- Restore testing: periodic restore drill is required before production milestones.

### Observability Baseline
- Logging: structured application and proxy logs, persisted on host.
- Metrics: basic host and container health metrics (CPU, memory, disk,
  restart counts).
- Uptime checks: external HTTP health check for primary public endpoints.
- Alerts: simple threshold/availability notifications to one operator channel.

### Positive Consequences
- Faster content delivery with mature admin UX and editorial workflow support
- Reduced custom feature burden versus building a bespoke Django CMS layer
- Stronger migration safety by standardizing on PostgreSQL and container runtime
- Early operational discipline through backups and basic monitoring

### Negative Consequences
- Additional framework dependency (Wagtail) to maintain and upgrade
- PostgreSQL adds some operational cost versus SQLite for very early MVP stage
- Media storage migration (local volume to object storage) still needs execution

## Pros and Cons of the Options

### Option: Django + custom models/admin
- Good: maximum control and minimal external dependencies
- Bad: reinvents CMS/editorial features and slows MVP delivery

### Option: Django + Wagtail CMS
- Good: mature CMS capabilities, multilingual support patterns, strong admin UX
- Bad: larger dependency surface than custom Django admin

### Option: Static frontend + separate headless CMS
- Good: clear separation of concerns and strong frontend performance profile
- Bad: higher integration complexity and weaker fit for current speed/familiarity goals