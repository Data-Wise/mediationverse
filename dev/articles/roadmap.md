# Development Roadmap

2 minutes · Reference

**TL;DR**

- This page gives the direction in four steps.
- Detailed phases, milestones and status are in the [mediation-planning
  hub](https://github.com/data-wise/mediation-planning).

## What the ecosystem is

See the
[Ecosystem](https://Data-Wise.github.io/mediationverse/dev/articles/ecosystem.md)
article for the packages and their roles.

## Direction (high level)

1.  **Foundation** — medfit is on CRAN. It fits and extracts models
    (lm/glm, lmer, lavaan and its own SEM engine) and bootstraps
    effects.
2.  **Integration** — probmed, RMediation and missingmed work from
    medfit’s fitted objects instead of duplicating them.
3.  **CRAN** — medfit and RMediation are published. The others follow in
    dependency order, and mediationverse goes last.
4.  **Next methods** — Bayesian (`brms`) engines and targeted learning
    (`tmle3`).

## Current status & detailed plan

- [Master
  Roadmap](https://github.com/data-wise/mediation-planning/blob/main/docs/ROADMAP.md)
  — detailed phases and timeline
- [PROJECT-HUB](https://github.com/data-wise/mediation-planning/blob/main/PROJECT-HUB.md)
  — dashboard and current focus
- [TODOS](https://github.com/data-wise/mediation-planning/blob/main/TODOS.md)
  — active cross-package tasks

## See also

- [Ecosystem](https://Data-Wise.github.io/mediationverse/dev/articles/ecosystem.md)
  — package map, roles, websites

## Feedback

**Project Lead:** Davood Tofighi (<dtofighi@gmail.com>) · [GitHub
Issues](https://github.com/data-wise/mediationverse/issues) · [Feature
Requests](https://github.com/data-wise/mediationverse/issues/new)

**Next step:** Open the [Master
Roadmap](https://github.com/data-wise/mediation-planning/blob/main/docs/ROADMAP.md)
for the detailed phases.
