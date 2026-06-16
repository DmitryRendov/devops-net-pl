# 1. Record architecture decisions

- Status: accepted
- Date: 2025-01-XX

## Context and Problem Statement
We need a lightweight way to capture significant architecture decisions so future-us
(and AI assistants) can understand *why* things are the way they are.

## Decision
Use **MADR** (Markdown Architecture Decision Records) under `docs/architecture/adr/`.

## Consequences
- Every non-trivial choice gets an ADR
- New ADRs added via PR alongside the change
- Index in `README.md` kept up to date