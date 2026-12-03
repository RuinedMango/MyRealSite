@param boolean dev
@param String title
@param String description

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="description" content="${description}">
<meta name="author" content="RuinedMango">
<meta id="theme-color-meta" name="theme-color" content="#050608">
<meta name="color-scheme" content="dark">

<%-- Apply the saved theme before the stylesheet loads so there is no flash. --%>
<script>
    try {
        var savedTheme = localStorage.getItem("ruinedmango-theme");
        if (savedTheme !== "pixel" && savedTheme !== "yokai") {
            savedTheme = "night";
        }
        document.documentElement.dataset.theme = savedTheme;
        var themeColor = document.querySelector('meta[name="theme-color"]');
        if (themeColor) {
            themeColor.content = savedTheme === "pixel" ? "#0b0d1a"
                : savedTheme === "yokai" ? "#0e1013"
                : "#050608";
        }
    } catch (error) {
        document.documentElement.dataset.theme = "night";
    }
</script>

<meta property="og:type" content="website">
<meta property="og:title" content="${title}">
<meta property="og:description" content="${description}">
<meta name="twitter:card" content="summary">

<title>${title}</title>

<link rel="icon" type="image/png" href="/avatar.png">
<link rel="apple-touch-icon" href="/avatar.png">

@if(dev)
<script type="module" src="http://localhost:5173/@vite/client"></script>
<script type="module" src="http://localhost:5173/src/main.ts"></script>
@else
<link rel="stylesheet" href="/assets/index.css">
<script type="module" src="/assets/index.js"></script>
@endif
