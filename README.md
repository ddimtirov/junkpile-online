# Junkpile Online

Basic GitHub Pages site using GitHub's built-in Jekyll builder.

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
