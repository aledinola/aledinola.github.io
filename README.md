# Alessandro Di Nola’s academic website

This repository contains the HTML, stylesheet, and downloads for Alessandro Di Nola’s [official academic website](https://aledinola.github.io/). The [former Google Site](https://sites.google.com/site/alessandrodinolaphd/) is retired. Its homepage directs visitors here through the “My website has moved” link.

## Where to make changes

| To update | Edit |
| --- | --- |
| Biography, profile links, and news | [Home](index.html) |
| Papers, abstracts, and presentations | [Research](research/index.html) |
| Courses and teaching materials | [Teaching](teaching/index.html) and the [Heterogeneous Agents Macro subpage](teaching/heterogeneous-agents-macro/index.html) |
| Contact details | [Contact](contact/index.html) |
| Site-wide styling or homepage portrait | [Stylesheet](assets/site.css) or [portrait](assets/home-photo.png) |
| Downloadable documents and course files | [CV](files/cv/), [research](files/research/), or [teaching](files/teaching/) |

Edit the relevant HTML directly. When adding a download, place the supplied file in the appropriate directory and link it from the page. Preserve existing public file addresses so links in papers, emails, and bookmarks continue to work. The five [preview redirects](preview/) forward older bookmarks to the corresponding published pages.

## Publishing

GitHub Pages publishes from the root of `main`. Pull the latest changes with `git pull --ff-only`, check the edited pages and their links, then commit and push to `origin/main`. After the Pages deployment completes, check the affected URLs on the official website. See the [repository instructions](AGENTS.md) for the local checkout and synchronization workflow.

## Migration archive

The Google Sites captures, file checksums, and source-to-local mappings are preserved in Git history. The inventory records the 15 legacy document links that were still unresolved after the Bocconi teaching materials were restored on 10 December 2026. See the [archived inventory](https://github.com/aledinola/aledinola.github.io/blob/d46a178c6db72cfeb62b84c77c8905fa559f68c5/migration/INVENTORY.md), [migration records](https://github.com/aledinola/aledinola.github.io/tree/d46a178c6db72cfeb62b84c77c8905fa559f68c5/migration), and [captured page content](https://github.com/aledinola/aledinola.github.io/tree/d46a178c6db72cfeb62b84c77c8905fa559f68c5/content).

Third-party materials retain their original ownership and publication terms. This repository grants no blanket license.
