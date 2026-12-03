<header class="site-header sticky top-0 z-40 relative border-b border-wire/80">
    <div class="header-accent pointer-events-none absolute inset-x-0 bottom-0 h-px"></div>
    <div hx-get="/api/titlebar" hx-trigger="load" hx-swap="innerHTML">
        @template.components.titlebar()
    </div>
</header>
