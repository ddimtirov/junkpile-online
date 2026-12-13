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
    <ol class="post-list">
      {% for post in site.posts %}
        <li class="post-list-item">
          <div class="post-list-meta">
            <time datetime="{{ post.date | date_to_xmlschema }}">{{ post.date | date: "%B %-d, %Y" }}</time>
            {% if post.kicker %}
              <span class="post-kicker">{{ post.kicker }}</span>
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
  {% else %}
    <p class="post-list-empty">New writing will appear here.</p>
  {% endif %}
</section>
