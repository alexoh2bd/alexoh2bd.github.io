# alexoh2bd.github.io

Hugo site, deployed to GitHub Pages by `.github/workflows/gh-pages.yml` on every push to `main`.

## Write a blog post

```sh
hugo new content blog/my-post-title.md   # pre-filled front matter from archetypes/blog.md
hugo server -D                           # preview at http://localhost:1313, drafts included
```

Write Markdown under the front matter. When it's ready, set `draft: false` (or delete the line), commit and push.

- `excerpt` is the one-line summary shown in post lists.
- `tags: ["evals"]` also lists the post in the **Evals** section of the homepage.
- `report_link` / `report_label` add a highlighted link under the title (W&B report, repo, paper).
- Images: put files in `static/assets/img/...` and use `![alt](/assets/img/...)` or
  `{{< figure src="/assets/img/..." alt="..." caption="..." >}}`.

## Other content

- Papers: `data/publications.json` (`"evals": true` puts one in the Evals section).
- Projects: `data/projects.json` (`"featured": true` shows it on the homepage).
- Homepage text (bio, one-line summary, Evals intro): `[params]` in `hugo.toml`.
- Styles: `static/styles.css`.
