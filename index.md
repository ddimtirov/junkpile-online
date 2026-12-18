---
title: Home
description: My free-time writings and music.
---

<section class="post-index">
  <header class="post-index-header">
    <p class="eyebrow">Junkpile Online</p>
    <h1>Posts</h1>
    <p class="lead">Free-time writings and music.</p>
  </header>

  {% if site.posts.size > 0 %}
    {% assign unlisted_posts = site.posts | where: "unlisted", true %}
    {% assign kickers = site.posts | map: "kicker" | compact | uniq | sort %}
    {% if kickers.size > 0 %}
      <form class="post-filters" aria-label="Filter posts by kicker" autocomplete="off">
        <div class="post-filter-pills" role="group" aria-label="Filter posts by kicker">
          {% for kicker in kickers %}
            {% unless kicker == empty %}
              <label class="post-filter-option">
                <input class="post-filter-input visually-hidden" id="post-filter-{{ forloop.index0 }}" type="checkbox" autocomplete="off">
                <span class="post-filter-pill"><span class="post-filter-check" aria-hidden="true">✓</span>{{ kicker | escape }}</span>
              </label>
            {% endunless %}
          {% endfor %}
        </div>
        <button class="post-filter-clear" type="reset">Clear</button>
      </form>
      <style>
        .post-index:has(.post-filter-input:checked) .post-list-item {
          display: none;
        }
        {% for kicker in kickers %}
          {% unless kicker == empty %}
            .post-index:has(#post-filter-{{ forloop.index0 }}:checked) .post-list-item[data-kicker-index="{{ forloop.index0 }}"] {
              display: grid;
            }
          {% endunless %}
        {% endfor %}
        @supports not selector(:has(*)) {
          .post-filters { display: none; }
        }
      </style>
    {% endif %}
    {% if unlisted_posts.size > 0 %}
      <style>
        @supports selector(:has(*)) {
          .post-list-item[data-unlisted] { display: grid; }
          .post-unlisted-toggle { display: inline-flex; }
          .post-index:has(#show-unlisted:not(:checked)) .post-list .post-list-item[data-unlisted] {
            display: none;
          }
        }
      </style>
    {% endif %}
    <ol class="post-list">
      {% for post in site.posts %}
        {% assign kicker_index = nil %}
        {% for kicker in kickers %}
          {% if post.kicker == kicker %}
            {% assign kicker_index = forloop.index0 %}
            {% break %}
          {% endif %}
        {% endfor %}
        <li class="post-list-item"{% if kicker_index != nil %} data-kicker-index="{{ kicker_index }}"{% endif %}{% if post.unlisted == true %} data-unlisted{% endif %}>
          <div class="post-list-meta">
            <time datetime="{{ post.date | date_to_xmlschema }}">{{ post.date | date: "%B %-d, %Y" }}</time>
            {% if post.kicker or post.unlisted == true %}
              <div class="post-labels">
                {% if post.kicker %}
                  <span class="post-kicker">{{ post.kicker | escape }}</span>
                {% endif %}
                {% if post.unlisted == true %}
                  <span class="post-draft-badge">Draft</span>
                {% endif %}
              </div>
            {% endif %}
          </div>
          <div class="post-list-content">
            <h2><a href="{{ post.url | relative_url }}">{{ post.title }}</a></h2>
            {% if post.subtitle %}
              <p>{{ post.subtitle }}</p>
            {% elsif post.description %}
              <p>{{ post.description }}</p>
            {% else %}
              <p>{{ post.excerpt | strip_html | normalize_whitespace | truncate: 200 }}</p>
            {% endif %}
          </div>
          <a class="post-list-link" href="{{ post.url | relative_url }}" aria-label="Read {{ post.title | escape }}">Read <span aria-hidden="true">→</span></a>
        </li>
      {% endfor %}
    </ol>
    {% if unlisted_posts.size > 0 %}
      <label class="post-unlisted-toggle">
        <input id="show-unlisted" type="checkbox" autocomplete="off">
        <span>Show unlisted posts</span>
      </label>
      <script>
        (() => {
          const toggle = document.getElementById('show-unlisted');

          function syncFromUrl() {
            const value = new URL(window.location.href).searchParams.get('drafts');
            toggle.checked = value === 'true' || value === '';
          }

          syncFromUrl();
          toggle.addEventListener('change', () => {
            const url = new URL(window.location.href);
            if (toggle.checked) {
              url.searchParams.set('drafts', 'true');
            } else {
              url.searchParams.delete('drafts');
            }
            if (url.href !== window.location.href) {
              window.history.pushState(null, '', url);
            }
          });
          window.addEventListener('popstate', syncFromUrl);
          window.addEventListener('pageshow', syncFromUrl);
        })();
      </script>
    {% endif %}
  {% else %}
    <p class="post-list-empty">New writing will appear here.</p>
  {% endif %}
</section>
