# Website maintenance instructions

Alessandro Di Nola maintains his [official academic website](https://aledinola.github.io/) in this repository. Edit the HTML and assets on `main`. The former Google Site is retired and its homepage links visitors to the official site. Use the [README](README.md) to locate each page, its downloads, and the historical migration records.

## Content and public links

- Preserve the biography verbatim and retain research and teaching descriptions unless Alessandro requests an edit.
- Preserve the supplied document bytes and existing public URLs. Use the specific file Alessandro provides or identifies for a replacement. Report any ambiguous or inaccessible file.
- Keep external article, profile, and code links pointed to their original destinations. Leave Google Drive and Dropbox originals and sharing settings unchanged.
- Maintain the five redirects under `preview/` so existing bookmarks continue to open their corresponding pages. Keep the standard GitHub Pages address.

## Working across computers

1. On Alessandro’s current Windows computer, use `C:\Users\aledi\Documents\GitHub\aledinola.github.io` as the active checkout. The earlier OneDrive website checkout is obsolete.
2. Before editing, read the README and applicable repository instructions. Inspect the working tree and recent commits, then run `git pull --ff-only` on `main` when safe. Preserve unrelated local changes. Reconcile divergence without force-pushing or discarding work.
3. Verify the affected pages, downloads, and links. Inspect intended additions and the staged diff. Commit the task’s changes and push to `origin/main` as part of the authorized work. A push to `main` triggers publication from the repository root.
4. After pushing, verify that local `HEAD` matches `main` on GitHub. Check the deployment and affected public URLs. Pull any changes made directly on GitHub into the checkout and report remaining local changes or synchronization failures.
