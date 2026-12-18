# Junkpile Online

Basic GitHub Pages site using GitHub's built-in Jekyll builder.

## Unlisted posts

To publish an article without showing it in the default post list, add
`unlisted: true` to its front matter in `_posts/`. The article remains available
at its normal URL. The **Show unlisted posts** checkbox appears below the list
when at least one unlisted post exists. It works alongside the kicker filters.
Checking it adds `?drafts=true` to the URL. Share that URL to open the list with
unlisted posts visible. Unchecking it removes the parameter.

Unlisted posts are public and can be discovered using the checkbox. Use
`_drafts/` for articles that should be excluded from the normal site build.

## Local development

Install Ruby+Devkit for Windows:

```powershell
winget install --id RubyInstallerTeam.RubyWithDevKit.3.3 --exact --accept-package-agreements --accept-source-agreements
```

Reopen PowerShell, then run:

```powershell
.\scripts\serve.ps1
```

The script installs Bundler if needed, installs the gems into `vendor/bundle`,
and serves the site at:

```text
http://127.0.0.1:4000
```

### IDEA live preview

Use the **Jekyll Live Preview** run configuration in IDEA. It starts the local
Jekyll server with LiveReload enabled. Open this URL in IDEA's built-in browser
preview or in a normal browser:

```text
http://127.0.0.1:4000
```

Keep the run configuration active while editing. Jekyll regenerates the site when
files change, and LiveReload refreshes the preview.

Manual equivalent:

```powershell
bundle config set path vendor/bundle
bundle install
bundle exec jekyll serve --config _config.yml,_config.local.yml --host 127.0.0.1 --port 4000 --livereload
```

When `bundle install` creates `Gemfile.lock`, commit it if you want to pin the
local dependency set.

## GitHub Pages setup

1. Push this repository to `ddimtirov/junkpile-online`.
2. In the repository settings, open **Pages**.
3. Set the source to **Deploy from a branch**.
4. Choose the publishing branch and set the folder to **/**.
5. Save.

GitHub will build the site from the root directory.

## Custom domain

GitHub recommends adding the custom domain in the repository's Pages settings
before changing DNS at the provider.

The root-level `CNAME` file contains the canonical hostname:

```text
junkpile.online
```

Then configure the same hostname in the repository's GitHub Pages settings.

For Porkbun DNS, use these records:

- `www` `CNAME` pointing to `ddimtirov.github.io`.
- Apex/root `A` records pointing to:
  - `185.199.108.153`
  - `185.199.109.153`
  - `185.199.110.153`
  - `185.199.111.153`
- Optional apex/root `AAAA` records pointing to:
  - `2606:50c0:8000::153`
  - `2606:50c0:8001::153`
  - `2606:50c0:8002::153`
  - `2606:50c0:8003::153`

DNS changes can take time to propagate. After GitHub sees the DNS records, enable
**Enforce HTTPS** in the Pages settings.
