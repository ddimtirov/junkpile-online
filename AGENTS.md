# Project instructions

## Obsidian drafts and Jekyll publishing

- Obsidian articles are source material and must be treated as read-only. Never edit, rename, move, or delete an Obsidian source file. Do not write to the Obsidian vault.
- Publish an article by creating a separate Jekyll copy in `_posts/`. The Obsidian original stays in place and unchanged after publication.
- Use Jekyll post front matter appropriate to the site, including `layout: article`, a title, and the publication date in the post filename/front matter.
- Give every Jekyll post a concise `description`. Preserve an existing description unchanged; when the source has none, synthesize one from the article's actual content without adding unsupported claims.
- Map the Obsidian `Collection` metadata value to Jekyll's `kicker` field, preserving the value. Do not carry over Obsidian workflow fields such as `Status` unless they have a clear purpose on the public site.
- Keep the published article faithful to its source. Convert Obsidian-only formatting when needed for Jekyll; do not silently change or omit article content. Writing prompts included with an article are part of that article and must be included in the published copy. Convert Obsidian callouts to readable Markdown when needed.
- Exclude material labeled as an AI/model-suggested rewrite only when it is clearly editorial scaffolding rather than part of the author's article. Ask if that distinction is unclear.
- When adding a post, preserve the source file's other meaningful publication details, such as its date and description, where available. Avoid inventing metadata.
- Never describe publishing as moving the article: it is copied/adapted into Jekyll while the Obsidian source remains untouched.
