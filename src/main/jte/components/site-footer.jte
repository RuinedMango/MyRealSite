@import java.time.Year

<footer class="relative z-10 border-t border-wire/80">
    <div class="mx-auto flex max-w-5xl flex-col gap-3 px-6 py-8 text-xs text-mist sm:flex-row sm:items-center sm:justify-between">
        <p>© ${Year.now().getValue()} RuinedMango</p>
        <div class="flex flex-wrap items-center gap-4">
            <a href="/guestbook" class="focus-ring rounded-sm transition-colors hover:text-paper">Guestbook</a>
            <a href="https://ruinedmango.itch.io/" target="_blank" rel="noreferrer"
               class="focus-ring rounded-sm transition-colors hover:text-paper">itch.io</a>
            <a href="https://github.com/RuinedMango/MyRealSite" target="_blank" rel="noreferrer"
               class="focus-ring rounded-sm transition-colors hover:text-paper">Source</a>
            <a href="https://github.com/RuinedMango" target="_blank" rel="noreferrer"
               class="focus-ring rounded-sm transition-colors hover:text-paper">GitHub</a>
        </div>
    </div>
</footer>
