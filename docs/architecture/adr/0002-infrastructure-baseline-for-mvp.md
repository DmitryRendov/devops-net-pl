# 2. Infrastructure baseline for MVP

- Status: accepted
- Date: 2026-06-16
- Deciders: @drendov

## Context and Problem Statement
The project is in Phase 1 (Discovery) and needs a pragmatic infrastructure baseline
that can be launched quickly by a solo founder, stay low-cost during MVP, and avoid
rework when traffic grows.

The domain is already operating under Cloudflare, including a Cyrillic IDN setup.
The founder prefers a VPS-first launch and a later migration to AWS container
services. Reverse proxy tooling should minimize ops overhead.

## Decision Drivers
- Fast time-to-production for a solo operator
- Low monthly cost for MVP traffic
- Docker-first setup to keep migration path straightforward
- Keep origin stack simple and observable
- Preserve a clean path to AWS ECS/EKS without app rewrites

## Considered Options
- Nginx on VPS, migrate later
- Caddy on VPS, migrate later
- Directly start on AWS managed container platform

## Decision Outcome
Chosen option: **"Cloudflare edge + Caddy reverse proxy on Dockerized VPS, with
planned migration to AWS ECS/EKS when justified by traffic/operational needs"**.

### Infrastructure Baseline
- Cloudflare remains the DNS/CDN/edge security layer.
- VPS is the initial origin environment.
- Caddy is the origin reverse proxy and TLS terminator.
- Application services are containerized from day one.
- Deployment artifacts and runtime assumptions must remain compatible with ECS/EKS.

### Positive Consequences
- Rapid MVP launch with minimal proxy configuration burden
- Lower early-stage infrastructure spend versus immediate managed cloud rollout
- Containerized services reduce migration friction to AWS
- Cloudflare continues to provide edge performance and protection

### Negative Consequences
- Future migration work is still required (networking, secrets, observability,
  deployment workflows)
- VPS operations remain a responsibility during MVP phase
- Two-layer traffic flow (Cloudflare + origin proxy) needs clear SSL/header
  configuration

## Pros and Cons of the Options

### Option: Nginx on VPS, migrate later
- Good: familiar standard, extensive ecosystem
- Bad: more manual TLS/proxy setup and ongoing config maintenance for solo MVP

### Option: Caddy on VPS, migrate later
- Good: simpler secure defaults, fast setup, low ops overhead
- Bad: less team familiarity in some orgs compared to Nginx

### Option: Start directly on AWS managed containers
- Good: avoids future migration and provides managed primitives from day one
- Bad: higher early complexity and cost before product-market validation