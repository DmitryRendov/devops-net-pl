# Content Strategy

Discovery snapshot: 2026-06-16  
Phase 2: Strategy.

## Positioning Options

### Option 1: "The Delivery Manager's Guide to Cloud Architecture" (RECOMMENDED)
**Angle:** Architecture-in-practice plus the architect-manager seat, with tactical DevOps and selective Minecraft lab stories as supporting tracks.
- Unique: Most DevOps content is tool-focused; manager+architecture lens is rare and valuable
- Fit: Directly leverages 15+ years delivery experience + current DM role
- Audience: Middle/Senior engineers wanting to grow into leadership + managers seeking architecture guidance
- Monetization: Supports low-pressure monetization later (optional consulting leads, lightweight products)

| Advantage | Why it matters |
| :-- | :-- |
| Architect who also delivers | You've seen designs survive contact with reality |
| 15+ years = pre-cloud + cloud | You can compare eras (rare in younger audiences) |
| Multi-cloud hands-on (AWS+Azure+GCP) | Most write about one cloud only |
| Real Terraform/Ansible/TeamCity at scale | Not just tutorials — actual delivery scars |
| 10-year pet project = long-game thinker | Credibility through endurance |
| Belarus/EE perspective | Different cost structures, regulatory context, hiring markets |
| Java + Django + DevOps | You can speak to both sides of the dev/ops fence |

### Option 2: "Real-World Terraform & IaC Patterns from Production"
**Angle:** Hands-on DevOps tutorials, postmortems, cost optimization playbooks.
- Unique: Good, but higher competition from other IaC blogs
- Fit: Strong technical depth, but narrows audience to infrastructure engineers
- Monetization: Affiliate links, tool partnerships

### Option 3: "Career Pivot: From Engineer to Technical Lead/Architect"
**Angle:** Lessons on building credibility, managing teams, transitioning into leadership roles.
- Unique: Growing audience, but market is saturated with career advice
- Fit: Personal journey is strong, but less unique angle
- Monetization: Consulting, career coaching, paid workshops

## Recommended Positioning
**Option 1: "The Delivery Manager's Guide to Cloud Architecture"**
- Combines your strongest differentiator (15+ yrs + manager lens) with architecture depth
- Attracts both individual contributors and decision-makers
- Lower competition than pure tool tutorials
- Fits your updated 4+1 pillar model, where Minecraft content adds warmth and SEO without diluting the core
- Keeps monetization optional while audience and writing rhythm are still stabilizing

## Content Pillars
1. Architecture in Practice — How decisions actually play out, not how the AWS Well-Architected pillars say they should
2. The Architect-Manager Hybrid — I'm a Delivery Manager who reads PRs. Here's why
3. Automation & Pragmatic DevOps — The Ansible/Terraform/TeamCity tactical pillar
4. Career, Mentorship & The Long Game — Staying technical at 45: what I do, what I dropped
5. Breaking In When AI Raised the Bar — Helping AI-native entrants close the experience & hands-on gap
6. Bonus Pillar: The Minecraft Lab — 10+ years Minecraft setup in production

## Cadence
- Target: 2 posts/month (aligned to 4h/week budget)
- Mix: 50% architecture/delivery, 25% career, 15% AI-native juniors, 10% minecraft lab

## Starter Backlog (10 Topics)

### Top 10 Starter Posts (Recommended Order)

| # | Title | Pillar | Why first |
| :-- | :-- | :-- | :-- |
| 1 | "Why I'm starting this blog (and not posting on LinkedIn)" | Career | Sets voice, manifesto, mailing-list bait |
| 2 | "I'm a Delivery Manager who reads PRs. Here's why." | Hybrid | Defines your unique angle immediately |
| 3 | "10 years running a Minecraft server on AWS+GCP: the architecture" | Minecraft | SEO + showcase your range |
| 4 | "Well-Architected vs. Well-Delivered" | Architecture | Strong opinion piece, shareable |
| 5 | "AWS GenAI certification: worth it in 2026?" | Career | Searchable, fresh, ranks fast |
| 6 | "Architectural debt in sprint planning: the conversation nobody has" | Hybrid | Original, manager+architect angle |
| 7 | "Terraform module design that survives 3+ years" | Automation | Practical, evergreen |
| 8 | "Multi-cloud: strategy or résumé-driven development?" | Architecture | Controversial, drives engagement |
| 9 | "Saying no to the customer's tech choice" | Hybrid | Manager wisdom, highly relatable |
| 10 | "Staying technical at 45" | Career | Closes the loop on personal brand |
| 11 | "AI writes the code. Who debugs it? Why juniors still need to go deep." | AI-Native | Timely, high-SEO, opens the new pillar + learning-product funnel |

### Pillar 1: 🏛 Architecture in Practice

- "Well-Architected vs. Well-Delivered: where the framework lies to you"
- Multi-cloud: when it's strategy, when it's resume-driven development
- Cost optimization stories: the AWS bill that made me redesign
- Terraform module design that survives 3+ years (most don't)
- Choosing between EKS, ECS, and "just run it on EC2" — decision frameworks
- State management for Terraform across teams — what breaks at scale
- "We picked X over Y. Two years later, here's what happened." (post-mortem genre)
- IaC anti-patterns I shipped to production (vulnerability sells)
- Picking a CI/CD tool in 2025: TeamCity vs GitHub Actions vs GitLab vs Jenkins — honest comparison from someone who's used them
- Building a landing zone that doesn't need a rewrite in 12 months

### Pillar 2: 🎩 The Architect-Manager Hybrid
This is the main differentiated pillar. Nobody else writes from this exact seat.

- "I'm a Delivery Manager who reads PRs. Here's why."
- When the architect should NOT be in the room (and when they must)
- Estimating cloud projects without lying to the customer
- Translating architecture decisions into delivery risk (the missing skill)
- Saying no to the customer's tech choice — a playbook
- The "Solution Architect → Delivery Manager" career path: what I gained and lost
- How to run a tech-heavy project without becoming the bottleneck
- Architectural debt vs. delivery pressure: managing the trade-off in sprint planning
- Interviewing cloud engineers when you're the manager AND the architect
- Why your delivery manager should understand Terraform state (yes, really)
- The handoff problem: architect designs, team delivers, nobody owns the gap
- Steering committees, RACI, and other things that work when you don't fight them

### Pillar 3: 🔧 Automation & Pragmatic DevOps
The Ansible/Terraform/TeamCity tactical pillar.

- The Ansible role I've maintained for 10 years (pet project as case study)
- Terraform + Ansible: when to use which, with examples
- TeamCity pipelines that scale beyond one team — patterns and pitfalls
- GitOps without the cult: what's worth adopting from ArgoCD-land
- Multi-cloud Terraform: AWS + GCP in one stack, lessons learned (your Minecraft setup!)
- Self-hosted vs. SaaS for small teams (cost + ops trade-off)
- Automating yourself out of a job (and what you do next)
- The five Ansible patterns I still use in 2025
- Idempotency is a lie sometimes. Here's how to handle it.
- Linux hardening for small AWS deployments — minimal viable security
- Backup and DR for hobby/SMB projects: what's actually enough

### Pillar 4: 🚀 Career, Mentorship & The Long Game
The "45 years old, 15+ years in IT" perspective.

- Staying technical at 45: what I do, what I dropped
- The certifications that mattered and the ones that didn't (AWS path)
- Going for AWS GenAI cert in 2026: was it worth it? (specific, fresh)
- From Belarus to global cloud projects: a career path that wasn't obvious
- The senior engineer's reading list: books that aged well
- Pet projects as career insurance: 10 years of running a Minecraft server
- Burnout-proofing a 15-year career
- What I'd tell my 30-year-old self about cloud
- Mentoring junior engineers when you don't have time
- LinkedIn vs. blog: why I post here, not there (great opening post!)
- The "Delivery Manager" title: glamorous title, what it actually means

### Pillar 5: 🤖 Breaking In When AI Raised the Bar
Addresses the **AI-native entrants** segment (see audience.md). Helps new engineers close the *experience & hands-on* gap that AI cannot fill — turning AI-accelerated learning into demonstrable, operated systems. High empathy, high SEO, and a natural funnel into future learning products.

**Core thesis:** AI gives everyone the *answer*; it doesn't give you *judgment*. The new moat for juniors is provable hands-on experience, debugging instinct, and production sense.

Topics:
- "AI writes the code. Who debugs it? Why juniors still need to go deep."
- "From AI-generated to AI-operated: ship one small system you actually run"
- "The junior's portfolio in 2026: real running systems, not tutorial clones"
- "How to tell when your AI assistant is confidently wrong (infra edition)"
- "Build production sense without a production job: a hands-on lab path"
- "What employers really mean by 'senior expectations from juniors'"
- "The 5 fundamentals AI lets you skip — and why that ends your career" (networking, IAM, state, failure modes, cost)
- "Interviewing as a junior in an AI-native world: how to prove judgment"
- "Use AI to learn 10x faster — then prove you didn't cheat yourself"
- "A starter homelab/cloud lab that teaches what bootcamps skip"
- "Reading an AI-generated Terraform plan: a junior's survival guide"

> Funnel note: this pillar is the most direct bridge to future courses/learning products. Keep posts actionable (labs, checklists, portfolio prompts) so they double as lead magnets.

### Bonus Pillar: 🎮 The Minecraft Lab
Optional 6th pillar — your secret weapon for SEO + warmth.

- It's a real production system (uptime, users, costs, incidents)
- It's a small enough scope to fully explain
- It crosses tech/hobby — humanizes you
- "How I run X on AWS for $Y/month" is massively SEO-friendly

Topics:
- Running a Minecraft server on AWS for 10 years: the architecture evolved 4 times
- Why I moved part of the workload from AWS to GCP (cost comparison)
- The Terraform/Ansible setup behind a hobby Minecraft server
- My Java plugin shipped on SpigotMC: dev → release → maintenance
- The cheapest reliable way to run a small game server in 2026
- What hosting a community taught me about SRE
- Auto-scaling a game server: overengineering for fun


## Rationale
- Topics are specific enough to rank for SEO (not "cloud tips")
- Mix of postmortems + lessons + frameworks to attract consulting leads
- Balance between tactical (architecture) and aspirational (career)

> Language strategy matters here: Architecture-Manager hybrid topics work great in English (global audience, no competition). Career and Minecraft topics could work well in Russian (less competition, loyal audience).