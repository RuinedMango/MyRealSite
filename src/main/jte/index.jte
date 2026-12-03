@import com.ruinedmango.project.Project

@param boolean dev
@param java.util.List<Project> projects

<!doctype html>
<html lang="en" class="scroll-smooth" data-theme="night">
<head>
    @template.components.head(dev, "RuinedMango — Java Developer", "Java developer building games, tools, and websites. My goal is to bring Java's performance and game-engine viability into the future.")
</head>

<body class="min-h-screen overflow-x-hidden bg-night text-paper antialiased selection:bg-signal selection:text-night">
<a href="#main"
   class="sr-only focus:not-sr-only focus:absolute focus:top-4 focus:left-4 focus:z-50 focus:rounded-card focus:bg-paper focus:px-4 focus:py-2 focus:font-semibold focus:text-night">
    Skip to content
</a>

@template.components.atmosphere()

@template.components.site-header()

<main id="main" class="relative z-10">
    <section class="mx-auto max-w-5xl px-6 pt-20 pb-16 sm:pt-28">
        <div class="max-w-3xl">
            <h1 class="text-4xl font-bold tracking-tight text-balance sm:text-6xl">
                I build <span class="hero-accent">software in Java</span>:
                games, tools, and websites.
            </h1>

            <p class="mt-6 max-w-2xl text-lg leading-relaxed text-mist">
                I'm RuinedMango, a self-taught Java developer. My goal is to bring Java's
                performance and game-engine viability into the future, and I use it for
                game engines, desktop tools, and server-rendered sites. When a project
                needs something else, I reach for Zig, Go, C, or TypeScript.
            </p>

            <div class="mt-8 flex flex-wrap gap-3">
                <a href="#work" class="focus-ring btn-primary">
                    See my work
                    <svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                         stroke-width="1.75" class="size-4">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M5 12h14M13 6l6 6-6 6"/>
                    </svg>
                </a>
                <a href="mailto:ruinedmango@ruinedmango.com" class="focus-ring btn-secondary">
                    Email me
                </a>
            </div>

            <p class="mt-8 text-sm text-mist">
                Currently working on
                <a href="https://github.com/RuinedMango/dreampool" target="_blank" rel="noreferrer"
                   class="focus-ring rounded-sm text-paper underline decoration-wire underline-offset-4 transition-colors hover:decoration-sodium">dreampool</a>,
                a Java game framework built around PS1-style limits.
            </p>
        </div>
    </section>

    <section id="work" class="scroll-mt-24 border-t border-wire/80">
        <div class="mx-auto max-w-5xl px-6 py-16">
            <div class="flex flex-col gap-3 sm:flex-row sm:items-end sm:justify-between">
                <div>
                    <h2 class="text-2xl font-bold tracking-tight sm:text-3xl">Work</h2>
                    <p class="mt-2 max-w-xl text-sm leading-relaxed text-mist">
                        A few projects I'm happy with. Mostly Java, with a Go and Zig detour.
                    </p>
                </div>
                <div class="flex flex-wrap items-center gap-x-5 gap-y-2 self-start text-sm text-mist sm:self-auto">
                    <a href="https://ruinedmango.itch.io/" target="_blank" rel="noreferrer"
                       class="focus-ring rounded-sm transition-colors hover:text-paper">
                        itch.io ↗
                    </a>
                    <a href="https://github.com/RuinedMango?tab=repositories" target="_blank" rel="noreferrer"
                       class="focus-ring rounded-sm transition-colors hover:text-paper">
                        More on GitHub →
                    </a>
                </div>
            </div>

            <div class="mt-8 grid gap-4 md:grid-cols-2">
                <a href="https://github.com/RuinedMango/MyRealSite" target="_blank" rel="noreferrer"
                   class="focus-ring group flex flex-col rounded-card border border-wire warm-card p-6 transition-colors hover:border-sodium/40">
                    <div class="flex items-start justify-between gap-4">
                        <h3 class="text-xl font-semibold tracking-tight text-paper transition-colors group-hover:text-sodium">
                            MyRealSite
                        </h3>
                        <span class="shrink-0 font-mono text-[10px] tracking-[0.14em] text-mist uppercase">Website</span>
                    </div>
                    <p class="mt-3 text-sm leading-relaxed text-mist">
                        This site. Java on the server with Javalin and JTE, HTMX and a little
                        Alpine on the frontend, Tailwind for styles. It runs as a single jar.
                    </p>
                    <ul class="mt-auto flex flex-wrap gap-2 pt-5">
                        <li class="tag">Java</li>
                        <li class="tag">Javalin</li>
                        <li class="tag">JTE</li>
                        <li class="tag">HTMX</li>
                        <li class="tag">Alpine</li>
                        <li class="tag">Tailwind</li>
                    </ul>
                </a>

                <a href="https://fixedheight.com" target="_blank" rel="noreferrer"
                   class="focus-ring group flex flex-col rounded-card border border-wire warm-card p-6 transition-colors hover:border-sodium/40">
                    <div class="flex items-start justify-between gap-4">
                        <h3 class="text-xl font-semibold tracking-tight text-paper transition-colors group-hover:text-sodium">
                            Fixed Height LLC
                        </h3>
                        <span class="shrink-0 font-mono text-[10px] tracking-[0.14em] text-mist uppercase">Commission</span>
                    </div>
                    <p class="mt-3 text-sm leading-relaxed text-mist">
                        A commissioned site for a land-surveying company in Alaska. Services, quote requests,
                        and company information.
                    </p>
                    <ul class="mt-auto flex flex-wrap gap-2 pt-5">
                        <li class="tag">Client work</li>
                        <li class="tag">Website</li>
                    </ul>
                </a>

                @for(Project project : projects)
                <a href="${project.url()}" target="_blank" rel="noreferrer"
                   class="focus-ring group flex flex-col rounded-card border border-wire warm-card p-6 transition-colors hover:border-sodium/40">
                    <div class="flex items-start justify-between gap-4">
                        <h3 class="text-lg font-semibold tracking-tight text-paper transition-colors group-hover:text-sodium">
                            ${project.name()}
                        </h3>
                        <span class="shrink-0 font-mono text-[10px] tracking-[0.14em] text-mist uppercase">${project.language()}</span>
                    </div>
                    <p class="mt-3 text-sm leading-relaxed text-mist">
                        ${project.description()}
                    </p>
                </a>
                @endfor
            </div>
        </div>
    </section>

    <section id="about" class="scroll-mt-24 border-t border-wire/80">
        <div class="mx-auto grid max-w-5xl gap-12 px-6 py-16 lg:grid-cols-[1.1fr_0.9fr]">
            <div>
                <h2 class="text-2xl font-bold tracking-tight sm:text-3xl">About</h2>
                <div class="mt-4 space-y-4 text-sm leading-relaxed text-mist">
                    <p>
                        I'm self-taught, and Java is my main language. I started with Java
                        and graphics programming, then learned other languages by building
                        things I wanted to use.
                    </p>
                    <p>
                        Most of what I make is Java: games, engines, and developer tools.
                        The dreampool framework is where I'm working on the performance
                        and game-engine side of that goal. I also build server-rendered
                        sites with Javalin. I built
                        <a href="https://fixedheight.com" target="_blank" rel="noreferrer"
                           class="focus-ring rounded-sm text-paper underline decoration-wire underline-offset-4 transition-colors hover:decoration-sodium">fixedheight.com</a>
                        for Fixed Height LLC, a land-surveying company in Alaska.
                    </p>
                    <p>
                        Away from Java, I'm getting better at Go.
                    </p>
                </div>
                <p class="mt-6 text-sm text-mist">
                    You can find me on
                    <a href="https://github.com/RuinedMango" target="_blank" rel="noreferrer"
                       class="focus-ring rounded-sm text-paper underline decoration-wire underline-offset-4 transition-colors hover:decoration-sodium">GitHub</a>,
                    <a href="https://ruinedmango.itch.io/" target="_blank" rel="noreferrer"
                       class="focus-ring rounded-sm text-paper underline decoration-wire underline-offset-4 transition-colors hover:decoration-sodium">itch.io</a>,
                    <a href="https://www.youtube.com/@Obliteratedmango" target="_blank" rel="noreferrer"
                       class="focus-ring rounded-sm text-paper underline decoration-wire underline-offset-4 transition-colors hover:decoration-sodium">YouTube</a>,
                    and
                    <a href="https://www.twitch.tv/Obliteratedmango" target="_blank" rel="noreferrer"
                       class="focus-ring rounded-sm text-paper underline decoration-wire underline-offset-4 transition-colors hover:decoration-sodium">Twitch</a>.
                </p>
            </div>

            <div>
                <h3 class="text-sm font-semibold text-paper">Tools</h3>
                <dl class="mt-4 divide-y divide-wire/70 border-y border-wire/70 text-sm">
                    <div class="flex gap-6 py-3">
                        <dt class="w-24 shrink-0 text-mist">Main language</dt>
                        <dd class="font-semibold text-paper">Java</dd>
                    </div>
                    <div class="flex gap-6 py-3">
                        <dt class="w-24 shrink-0 text-mist">Also use</dt>
                        <dd class="text-paper">Zig, Go, TypeScript, C / C++, PHP</dd>
                    </div>
                    <div class="flex gap-6 py-3">
                        <dt class="w-24 shrink-0 text-mist">Graphics</dt>
                        <dd class="text-paper">OpenGL, SDL2</dd>
                    </div>
                    <div class="flex gap-6 py-3">
                        <dt class="w-24 shrink-0 text-mist">Web</dt>
                        <dd class="text-paper">Javalin, JTE, HTMX, Alpine.js, Tailwind CSS</dd>
                    </div>
                    <div class="flex gap-6 py-3">
                        <dt class="w-24 shrink-0 text-mist">Build</dt>
                        <dd class="text-paper">Gradle, Vite, Git</dd>
                    </div>
                </dl>
            </div>
        </div>
    </section>

    <section id="contact" class="scroll-mt-24 border-t border-wire/80">
        <div class="mx-auto max-w-5xl px-6 py-16">
            <div class="max-w-2xl">
                <h2 class="text-2xl font-bold tracking-tight sm:text-3xl">Contact</h2>
                <p class="mt-4 text-sm leading-relaxed text-mist">
                    Want to hire me or talk about a project? Email me. I'm available for freelance
                    and full-time work.
                </p>

                <div x-data="{ copied: false }" class="mt-6 flex flex-wrap items-center gap-3">
                    <a href="mailto:ruinedmango@ruinedmango.com" class="focus-ring btn-primary">
                        Email me
                        <svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                             stroke-width="1.75" class="size-4">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M5 12h14M13 6l6 6-6 6"/>
                        </svg>
                    </a>
                    <button type="button"
                            @click="navigator.clipboard?.writeText('ruinedmango@ruinedmango.com'); copied = true"
                            class="focus-ring btn-secondary">
                        <span x-text="copied ? 'Copied' : 'Copy address'" aria-live="polite">Copy address</span>
                    </button>
                </div>

                <p class="mt-5 text-xs text-mist">
                    You can also find me on
                    <a href="https://github.com/RuinedMango" target="_blank" rel="noreferrer"
                       class="focus-ring rounded-sm text-paper underline decoration-wire underline-offset-4 transition-colors hover:decoration-sodium">GitHub</a>,
                    <a href="https://ruinedmango.itch.io/" target="_blank" rel="noreferrer"
                       class="focus-ring rounded-sm text-paper underline decoration-wire underline-offset-4 transition-colors hover:decoration-sodium">itch.io</a>,
                    or leave a note in the
                    <a href="/guestbook"
                       class="focus-ring rounded-sm text-paper underline decoration-wire underline-offset-4 transition-colors hover:decoration-sodium">guestbook</a>.
                </p>
            </div>
        </div>
    </section>
</main>

@template.components.site-footer()
</body>
</html>
