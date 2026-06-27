# 4. Tailwind CSS for MVP frontend styling

- Status: accepted
- Date: 2026-06-25
- Deciders: @drendov

## Context and Problem Statement
The MVP needs a lightweight, maintainable styling approach for a content-first blog
without shipping a generic template look. The stack should stay fast to implement
for a solo founder and work well with Django templates.

## Decision Drivers
- Minimal frontend complexity for MVP scope
- Fast iteration on page layout and readability
- Small CSS footprint in production
- Full control over visual style (light theme, no gradients)

## Considered Options
- Tailwind CSS
- Bootstrap
- Custom CSS only

## Decision Outcome
Chosen option: **"Tailwind CSS"**, because it enables fast, precise styling in
templates while keeping dependency surface small and avoiding heavy component
defaults.

### Positive Consequences
- Faster UI iteration directly in Django templates
- Easier enforcement of a custom, non-template visual language
- Smaller production CSS via utility purging

### Negative Consequences
- Utility-class-heavy markup can reduce readability in large templates
- Team members unfamiliar with Tailwind may need brief ramp-up

## Pros and Cons of the Options

### Tailwind CSS
- Good: high control, fast iteration, lightweight output after purge
- Bad: verbose class attributes in HTML templates

### Bootstrap
- Good: quick component assembly and broad familiarity
- Bad: recognizable default look and heavier unused styles unless customized

### Custom CSS only
- Good: zero framework dependency
- Bad: slower MVP delivery and higher maintenance for repeated patterns