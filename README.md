# flightlab-brand

The University of Bristol and Bristol Flight Lab artwork used by the Flight Lab
teaching templates. **One copy, so there is one thing to change.**

Before this repository existed the same five SVGs were byte-identical in three
places, and the ritual for updating them was "copy it across again".

## What's here

| File | Used for |
|---|---|
| `logo-bristol.svg` | The University crest, dark. |
| `logo-bristol-white.svg` | The University crest, for red and dark backgrounds. |
| `edge-header.svg` | The slanted red edge on slide and page headers. |
| `edge-section.svg` | The slanted edge on section dividers. |
| `edge-title.svg` | The slanted edge on title slides. |
| `edge-title-inverted.svg` | The same, inverted. |
| `favicon.svg` | Browser tab icon: a step response, in Bristol red. |
| `mark-step.svg` | The same step response in white, for the red header. |

The files sit at the repository root, with no `assets/` folder, so that a
consumer can mount the whole repository at whatever path its own layout wants.

## Using it

Templates **vendor** these files rather than depending on this repository at
build time, because npm installs a git dependency as a tarball and would not
fetch a submodule. Each template therefore carries a copy plus:

- `scripts/sync-brand.sh`, which refetches them from a pinned tag here;
- `BRAND-VERSION`, recording which tag the copy came from.

To change the artwork: change it here, tag a release, then run
`scripts/sync-brand.sh <tag>` in each template and commit the result. The
templates' own tags then carry the new artwork to the units.

## Consumers

- [`flightlab-marp-template`](https://github.com/BristolFlightLab/flightlab-marp-template) — Marp slide theme.
- [`flightlab-zensical-theme`](https://github.com/BristolFlightLab/flightlab-zensical-theme) — Zensical site theme.

## Licence

None. See [BRAND.md](BRAND.md).
