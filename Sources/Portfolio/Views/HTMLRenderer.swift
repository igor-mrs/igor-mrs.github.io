import Foundation

struct HTMLRenderer: Sendable {
    private static func esc(_ text: String) -> String {
        text
            .replacingOccurrences(of: "&", with: "&amp;")
            .replacingOccurrences(of: "<", with: "&lt;")
            .replacingOccurrences(of: ">", with: "&gt;")
            .replacingOccurrences(of: "\"", with: "&quot;")
    }

    private static func routePath(page: PageKind, lang: Language) -> String {
        switch (lang, page) {
        case (.pt, .home): return "/"
        case (.pt, .projects): return "/projetos/"
        case (.pt, .about): return "/sobre/"
        case (.en, .home): return "/en/"
        case (.en, .projects): return "/en/projetos/"
        case (.en, .about): return "/en/sobre/"
        }
    }

    private static func heroLinesHTML(from name: String) -> String {
        let words = name.split(separator: " ").map(String.init)
        if words.count <= 2 {
            return "<span class=\"title-clip\"><span class=\"title-inner\">\(esc(name))</span></span>"
        }
        let mid = words.count - 1
        let top = words.prefix(mid).joined(separator: " ")
        let bottom = words.suffix(from: mid).joined(separator: " ")
        return """
        <span class="title-clip"><span class="title-inner">\(esc(top))</span></span>
        <span class="title-clip"><span class="title-inner">\(esc(bottom))</span></span>
        """
    }

    static func render(
        page: PageKind,
        lang: Language,
        profile: Profile,
        projects: [Project]
    ) -> String {
        let htmlLang = lang == .pt ? "pt-BR" : "en"
        let pageTitle = titleFor(page: page, lang: lang, profile: profile)
        let metaDesc = esc(profile.hero.lead.value(for: lang))

        let navHTML = renderHeader(page: page, lang: lang, profile: profile, projectCount: projects.count)
        let bodyHTML: String
        switch page {
        case .home:
            bodyHTML = renderHome(lang: lang, profile: profile, projects: projects)
        case .projects:
            bodyHTML = renderProjects(lang: lang, projects: projects)
        case .about:
            bodyHTML = renderAbout(lang: lang, profile: profile)
        }
        let footerHTML = renderFooter(lang: lang, profile: profile)

        return """
        <!doctype html>
        <html lang="\(htmlLang)">
        <head>
          <meta charset="utf-8" />
          <meta name="viewport" content="width=device-width, initial-scale=1.0" />
          <title>\(esc(pageTitle))</title>
          <meta name="description" content="\(metaDesc)" />
          <script>
            (function () {
              var saved = localStorage.getItem('portfolio-theme');
              if (saved === 'dark') document.documentElement.classList.add('dark');
              else document.documentElement.classList.remove('dark');
            })();
          </script>
          <link rel="stylesheet" href="/styles/main.css" />
        </head>
        <body>
          <div class="scroll-progress" id="scroll-progress" aria-hidden="true"></div>
          <div class="proof-frame-crops" aria-hidden="true">
            <span class="crop-mark is-tl"></span>
            <span class="crop-mark is-tc"></span>
            <span class="crop-mark is-tr"></span>
            <span class="crop-mark is-ml"></span>
            <span class="crop-mark is-mr"></span>
            <span class="crop-mark is-bl"></span>
            <span class="crop-mark is-bc"></span>
            <span class="crop-mark is-br"></span>
          </div>
          \(navHTML)
          <main id="main-content" class="site-main">
            \(bodyHTML)
          </main>
          \(footerHTML)
          <script src="/scripts/vendor/gsap.min.js" defer></script>
          <script src="/scripts/vendor/ScrollTrigger.min.js" defer></script>
          <script src="/scripts/vendor/Flip.min.js" defer></script>
          <script src="/scripts/main.js" defer></script>
        </body>
        </html>
        """
    }

    private static func titleFor(page: PageKind, lang: Language, profile: Profile) -> String {
        switch (lang, page) {
        case (.pt, .home): return "\(profile.name) — Engenharia de Computação & iOS"
        case (.pt, .projects): return "Projetos — \(profile.name)"
        case (.pt, .about): return "Sobre — \(profile.name)"
        case (.en, .home): return "\(profile.name) — Computer Engineering & iOS"
        case (.en, .projects): return "Projects — \(profile.name)"
        case (.en, .about): return "About — \(profile.name)"
        }
    }

    private static func renderHeader(page: PageKind, lang: Language, profile: Profile, projectCount: Int) -> String {
        let homeHref = routePath(page: .home, lang: lang)
        let projectsHref = routePath(page: .projects, lang: lang)
        let aboutHref = routePath(page: .about, lang: lang)

        let otherLang: Language = lang == .pt ? .en : .pt
        let langSwitchHref = routePath(page: page, lang: otherLang)
        let langSwitchLabel = lang == .pt ? "EN" : "PT"

        let homeLabel = lang == .pt ? "Início" : "Home"
        let projectsLabel = lang == .pt ? "Projetos (\(projectCount))" : "Projects (\(projectCount))"
        let aboutLabel = lang == .pt ? "Sobre" : "About"
        let navAria = lang == .pt ? "Navegação principal" : "Primary navigation"
        let langAria = lang == .pt ? "Mudar idioma para inglês" : "Switch language to Portuguese"
        let themeAria = lang == .pt ? "Alternar tema claro e escuro" : "Toggle light and dark theme"
        let darkLabel = lang == .pt ? "Escuro" : "Dark"
        let lightLabel = lang == .pt ? "Claro" : "Light"

        return """
        <header class="site-header">
          <div class="container header-inner">
            <a class="brand" href="\(homeHref)">
              <span class="brand-dot" aria-hidden="true"></span>
              <span class="brand-name">\(esc(profile.name))</span>
              <span class="brand-handle mono-meta">@\(esc(profile.handle))</span>
            </a>

            <nav class="site-nav" aria-label="\(navAria)">
              <a class="nav-link \(page == .home ? "is-active" : "")" href="\(homeHref)">\(homeLabel)</a>
              <a class="nav-link \(page == .projects ? "is-active" : "")" href="\(projectsHref)">\(projectsLabel)</a>
              <a class="nav-link \(page == .about ? "is-active" : "")" href="\(aboutHref)">\(aboutLabel)</a>
            </nav>

            <div class="header-controls">
              <a class="control-btn" href="\(langSwitchHref)" aria-label="\(langAria)">\(langSwitchLabel)</a>
              <button type="button" class="control-btn" id="theme-toggle" aria-label="\(themeAria)">
                <span data-theme-label data-label-dark="\(darkLabel)" data-label-light="\(lightLabel)">\(darkLabel)</span>
              </button>
            </div>
          </div>
        </header>
        """
    }

    private static func renderHome(lang: Language, profile: Profile, projects: [Project]) -> String {
        let projectsHref = routePath(page: .projects, lang: lang)
        let aboutHref = routePath(page: .about, lang: lang)

        let wipProjects = projects.filter { $0.status == .wip }
        let archiveProjects = projects.filter { $0.status != .wip }

        let seeProjectsText = lang == .pt ? "Explorar projetos (\(projects.count))" : "Explore projects (\(projects.count))"
        let aboutMeText = lang == .pt ? "Trajetória & Stack" : "Journey & Stack"
        let nowHeading = lang == .pt ? "Atuação Atual" : "Current Focus"
        let buildingTitle = lang == .pt ? "Construindo agora" : "Building now"
        let buildingSub = lang == .pt
            ? "Sistemas e jogos em desenvolvimento ativo no laboratório e estágio."
            : "Systems and games under active development across lab and academy."
        let allTitle = lang == .pt ? "Publicados & Concluídos" : "Shipped & Finished"
        let allSub = lang == .pt
            ? "Aplicativos publicados, pesquisa tecnológica, web e jogos concluídos."
            : "Shipped apps, applied research, web tools, and completed games."
        let openAllText = lang == .pt ? "Ver todos em detalhes" : "View full sheets"
        let focusPrefix = lang == .pt ? "Foco atual:" : "Active focus:"

        let nowItemsHTML = profile.nowStrip.map { item in
            return """
            <div class="now-cell" data-gsap-now>
              <div class="now-place">\(esc(item.place))</div>
              <div class="now-role">\(esc(item.role.value(for: lang)))</div>
              <p class="now-summary">\(esc(item.summary.value(for: lang)))</p>
            </div>
            """
        }.joined(separator: "\n")

        let wipCardsHTML = wipProjects.map { project in
            let stackPreview = project.stack.prefix(4).map { esc($0.value(for: lang)) }.joined(separator: " · ")
            let iconHTML = project.iconUrl.map { url in
                "<img class=\"wip-icon\" src=\"\(esc(url))\" alt=\"\" width=\"44\" height=\"44\" loading=\"lazy\" />"
            } ?? ""
            let focusBlock = project.currentFocus.map { focus in
                """
                <p class="wip-focus"><span>\(focusPrefix)</span> \(esc(focus.value(for: lang)))</p>
                """
            } ?? ""

            return """
            <a class="wip-card" href="\(projectsHref)#\(esc(project.id))" data-gsap-wip>
              <div class="wip-top">
                <span class="plate-stamp is-wip-stamp">\(esc(project.statusLabel.value(for: lang)))</span>
                <span class="mono-meta">\(esc(project.platform))</span>
              </div>
              <div class="wip-title-row">
                \(iconHTML)
                <h3 class="wip-title">\(esc(project.title))</h3>
                <span class="arrow-shift" aria-hidden="true">→</span>
              </div>
              <p class="wip-tagline">\(esc(project.tagline.value(for: lang)))</p>
              \(focusBlock)
              <div class="wip-stack mono-meta">\(stackPreview)</div>
            </a>
            """
        }.joined(separator: "\n")

        let archiveRowsHTML = archiveProjects.map { project in
            let stackText = project.stack.prefix(3).map { esc($0.value(for: lang)) }.joined(separator: " · ")
            let iconHTML = project.iconUrl.map { url in
                "<img class=\"row-icon\" src=\"\(esc(url))\" alt=\"\" width=\"24\" height=\"24\" loading=\"lazy\" />"
            } ?? ""

            return """
            <a class="project-row" href="\(projectsHref)#\(esc(project.id))" data-gsap-row>
              <div class="row-year mono-meta">\(esc(project.year))</div>
              <div class="row-main">
                <div class="row-title-wrap">
                  \(iconHTML)
                  <span class="row-title">\(esc(project.title))</span>
                </div>
                <p class="row-tagline">\(esc(project.tagline.value(for: lang)))</p>
              </div>
              <div class="row-stack mono-meta">\(stackText)</div>
              <div class="row-status">
                <span class="mono-meta">\(esc(project.statusLabel.value(for: lang)))</span>
                <span class="arrow-shift" aria-hidden="true">→</span>
              </div>
            </a>
            """
        }.joined(separator: "\n")

        return """
        <section class="hero-specimen">
          <div class="container">
            <div class="hero-split">
              <div class="hero-identity">
                <h1 class="hero-title" data-gsap-title>\(heroLinesHTML(from: profile.fullName))</h1>
                <div class="hero-actions" data-gsap-hero>
                  <a class="btn-primary" href="\(projectsHref)">\(seeProjectsText) <span class="arrow-shift" aria-hidden="true">→</span></a>
                  <a class="btn-secondary" href="\(aboutHref)">\(aboutMeText)</a>
                </div>
              </div>

              <div class="hero-ledger" data-gsap-hero>
                <div class="hero-ledger-top">
                  <p class="hero-role">\(esc(profile.hero.eyebrow.value(for: lang)))</p>
                </div>
                <div class="hero-ledger-bottom">
                  <div class="hero-bio-col">
                    <p class="hero-lead">\(esc(profile.hero.lead.value(for: lang)))</p>
                    <p class="hero-secondary">\(esc(profile.hero.secondary.value(for: lang)))</p>
                  </div>
                  <figure class="hero-portrait-frame">
                    <img class="hero-photo" src="\(esc(profile.avatarUrl))" alt="\(esc(profile.fullName))" width="84" height="84" loading="eager" />
                  </figure>
                </div>
              </div>
            </div>
          </div>
        </section>

        <section class="section-block" aria-label="\(nowHeading)">
          <div class="container">
            <div class="specimen-rule is-section-rule" data-gsap-rule aria-hidden="true">
              <span class="rule-line"></span>
              <span class="rule-cross">+</span>
              <span class="rule-line"></span>
            </div>
            <div class="section-head" data-gsap-section>
              <div>
                <h2 class="section-title">\(nowHeading)</h2>
              </div>
            </div>
            <div class="now-grid">
              \(nowItemsHTML)
            </div>
          </div>
        </section>

        <section class="section-block">
          <div class="container">
            <div class="specimen-rule is-section-rule" data-gsap-rule aria-hidden="true">
              <span class="rule-line"></span>
              <span class="rule-cross">+</span>
              <span class="rule-line"></span>
            </div>
            <div class="section-head" data-gsap-section>
              <div>
                <h2 class="section-title">\(buildingTitle)</h2>
                <p class="section-subtitle">\(buildingSub)</p>
              </div>
            </div>
            <div class="wip-grid">
              \(wipCardsHTML)
            </div>
          </div>
        </section>

        <section class="section-block">
          <div class="container">
            <div class="specimen-rule is-section-rule" data-gsap-rule aria-hidden="true">
              <span class="rule-line"></span>
              <span class="rule-cross">+</span>
              <span class="rule-line"></span>
            </div>
            <div class="section-head" data-gsap-section>
              <div>
                <h2 class="section-title">\(allTitle)</h2>
                <p class="section-subtitle">\(allSub)</p>
              </div>
              <a class="section-link" href="\(projectsHref)">\(openAllText) <span class="arrow-shift" aria-hidden="true">→</span></a>
            </div>

            <div class="project-table">
              \(archiveRowsHTML)
            </div>
          </div>
        </section>
        """
    }

    private static func renderProjects(lang: Language, projects: [Project]) -> String {
        let title = lang == .pt ? "PROJETOS" : "PROJECTS"
        let intro = lang == .pt
            ? "Tudo o que venho construindo, estudando ou já coloquei no ar."
            : "Everything I have been building, studying, or already shipped."

        let filterAll = lang == .pt ? "Todos" : "All"
        let filterWip = lang == .pt ? "Construindo agora" : "In progress"
        let filterLive = lang == .pt ? "Publicados & Concluídos" : "Shipped & Finished"
        let filterProto = lang == .pt ? "Protótipos" : "Prototypes"
        let protoCount = projects.filter { $0.status == .prototype }.count
        let protoButtonHTML = protoCount > 0
            ? "<button type=\"button\" class=\"filter-btn\" data-filter=\"prototype\">\(filterProto) <span>\(protoCount)</span></button>"
            : ""

        let currentFocusHeading = lang == .pt ? "Em andamento" : "Current focus"
        let stackHeading = "Stack"
        let platformHeading = lang == .pt ? "Onde roda" : "Platform"
        let filterAria = lang == .pt ? "Filtrar projetos" : "Filter projects"

        let entriesHTML = projects.map { project in
            let stampClass = project.status == .wip ? "plate-stamp is-wip-stamp" : "plate-stamp"

            let iconHTML = project.iconUrl.map { url in
                "<img class=\"entry-icon\" src=\"\(esc(url))\" alt=\"\" width=\"38\" height=\"38\" loading=\"lazy\" />"
            } ?? ""

            let paragraphsHTML = project.description.value(for: lang).map { p in
                "<p>\(esc(p))</p>"
            }.joined(separator: "\n")

            let focusHTML = project.currentFocus.map { focus in
                """
                <div class="entry-focus">
                  <span class="focus-label">\(currentFocusHeading)</span>
                  <p>\(esc(focus.value(for: lang)))</p>
                </div>
                """
            } ?? ""

            let stackTagsHTML = project.stack.map { tech in
                "<span class=\"stack-item\">\(esc(tech.value(for: lang)))</span>"
            }.joined(separator: "\n")

            let linksHTML = project.links.map { link in
                """
                <a class="entry-link" href="\(esc(link.url))" target="_blank" rel="noopener noreferrer">
                  \(esc(link.label.value(for: lang))) <span class="arrow-shift" aria-hidden="true">↗</span>
                </a>
                """
            }.joined(separator: "\n")

            return """
            <article class="project-entry" id="\(esc(project.id))" data-status="\(project.status.rawValue)" data-gsap-entry>
              <div class="entry-aside">
                <div class="entry-meta-line">
                  <span class="mono-meta">\(esc(project.year))</span>
                  <span class="\(stampClass)">\(esc(project.statusLabel.value(for: lang)))</span>
                </div>

                <div class="entry-title-row">
                  \(iconHTML)
                  <h2 class="entry-title">\(esc(project.title))</h2>
                </div>

                <div class="entry-facts">
                  <div class="fact-row">
                    <span class="fact-key">\(platformHeading)</span>
                    <span class="fact-val">\(esc(project.platform))</span>
                  </div>
                  <div class="fact-row">
                    <span class="fact-key">\(stackHeading)</span>
                    <div class="stack-list">
                      \(stackTagsHTML)
                    </div>
                  </div>
                </div>

                \(linksHTML.isEmpty ? "" : "<div class=\"entry-links\">\(linksHTML)</div>")
              </div>

              <div class="entry-content">
                <p class="entry-tagline">\(esc(project.tagline.value(for: lang)))</p>
                <div class="entry-prose">
                  \(paragraphsHTML)
                </div>
                \(focusHTML)
              </div>
            </article>
            """
        }.joined(separator: "\n")

        return """
        <section class="page-head">
          <div class="container">
            <div class="page-head-split" data-gsap-hero>
              <h1 class="page-heading" data-gsap-title><span class="title-clip"><span class="title-inner">\(title)</span></span></h1>
              <div class="page-head-meta">
                <p class="page-intro">\(intro)</p>
                <div class="filter-bar" role="tablist" aria-label="\(filterAria)">
                  <button type="button" class="filter-btn is-active" data-filter="all">\(filterAll) <span>\(projects.count)</span></button>
                  <button type="button" class="filter-btn" data-filter="wip">\(filterWip) <span>\(projects.filter { $0.status == .wip }.count)</span></button>
                  <button type="button" class="filter-btn" data-filter="live">\(filterLive) <span>\(projects.filter { $0.status == .live }.count)</span></button>
                  \(protoButtonHTML)
                </div>
              </div>
            </div>
            <div class="specimen-rule" data-gsap-rule aria-hidden="true">
              <span class="rule-line"></span>
              <span class="rule-cross">+</span>
              <span class="rule-line"></span>
            </div>
          </div>
        </section>

        <section class="projects-list-section">
          <div class="container">
            <div class="projects-stack" id="projects-stack">
              \(entriesHTML)
            </div>
          </div>
        </section>
        """
    }

    private static func renderAbout(lang: Language, profile: Profile) -> String {
        let title = lang == .pt ? "SOBRE" : "ABOUT"
        let readmeTitle = lang == .pt ? "// sobre mim" : "// about me"
        let expTitle = lang == .pt ? "Experiência & Projetos" : "Work & Projects"
        let expSub = lang == .pt
            ? "Estágios, bolsas de pesquisa/extensão e atuação prática."
            : "Internships, fellowships, and hands-on engineering."
        let eduTitle = lang == .pt ? "Formação Acadêmica" : "Academic Education"
        let eduSub = lang == .pt
            ? "Graduação e formação técnica."
            : "University degree and technical high school."
        let toolsTitle = lang == .pt ? "Ferramentas & Stack" : "Tools & Stack"
        let contactTitle = lang == .pt ? "Contato" : "Get in touch"

        let readmeBulletsHTML = profile.about.readmeBullets.value(for: lang).map { bullet in
            "<li>\(esc(bullet))</li>"
        }.joined(separator: "\n")

        let storyHTML = profile.about.story.value(for: lang).map { p in
            "<p>\(esc(p))</p>"
        }.joined(separator: "\n")

        let expHTML = profile.experience.map { item in
            return """
            <div class="exp-item" data-gsap-row>
              <div class="exp-period mono-meta">
                <span>\(esc(item.period.value(for: lang)))</span>
              </div>
              <div class="exp-body">
                <h3 class="exp-role">\(esc(item.role.value(for: lang)))</h3>
                <div class="exp-org">\(esc(item.organization))</div>
                <p class="exp-summary">\(esc(item.summary.value(for: lang)))</p>
              </div>
            </div>
            """
        }.joined(separator: "\n")

        let eduHTML = profile.education.map { item in
            return """
            <article class="edu-card" data-gsap-card>
              <div class="edu-period mono-meta">\(esc(item.period.value(for: lang)))</div>
              <h3 class="edu-role">\(esc(item.role.value(for: lang)))</h3>
              <div class="edu-org">\(esc(item.organization))</div>
              <p class="edu-summary">\(esc(item.summary.value(for: lang)))</p>
            </article>
            """
        }.joined(separator: "\n")

        let toolsHTML = profile.tools.map { group in
            let itemsHTML = group.items.map { item in
                "<li>\(esc(item.value(for: lang)))</li>"
            }.joined(separator: "\n")

            return """
            <div class="tool-group" data-gsap-card>
              <h3 class="tool-category">\(esc(group.category.value(for: lang)))</h3>
              <ul class="tool-items">
                \(itemsHTML)
              </ul>
            </div>
            """
        }.joined(separator: "\n")

        return """
        <section class="page-head">
          <div class="container">
            <div class="about-hero-split" data-gsap-hero>
              <div class="about-title-col">
                <h1 class="page-heading" data-gsap-title><span class="title-clip"><span class="title-inner">\(title)</span></span></h1>
                <div class="about-person">
                  <img class="about-avatar" src="\(esc(profile.avatarUrl))" alt="\(esc(profile.fullName))" width="78" height="78" />
                  <div>
                    <div class="about-fullname">\(esc(profile.fullName))</div>
                    <div class="about-loc mono-meta">\(esc(profile.location)) · @\(esc(profile.handle))</div>
                  </div>
                </div>
              </div>
              <p class="page-intro mono-intro">\(esc(profile.about.intro.value(for: lang)))</p>
            </div>

            <div class="specimen-rule" data-gsap-rule aria-hidden="true">
              <span class="rule-line"></span>
              <span class="rule-cross">+</span>
              <span class="rule-line"></span>
            </div>
          </div>
        </section>

        <section class="section-block">
          <div class="container">
            <div class="about-overview-grid">
              <div class="readme-block" data-gsap-card>
                <div class="readme-top">
                  <h2 class="readme-heading">\(readmeTitle)</h2>
                </div>
                <ul class="readme-list">
                  \(readmeBulletsHTML)
                </ul>
              </div>
              <div class="about-story" data-gsap-card>
                \(storyHTML)
              </div>
            </div>
          </div>
        </section>

        <section class="section-block">
          <div class="container">
            <div class="specimen-rule is-section-rule" data-gsap-rule aria-hidden="true">
              <span class="rule-line"></span>
              <span class="rule-cross">+</span>
              <span class="rule-line"></span>
            </div>
            <div class="section-head" data-gsap-section>
              <div>
                <h2 class="section-title">\(expTitle)</h2>
                <p class="section-subtitle">\(expSub)</p>
              </div>
            </div>
            <div class="exp-list">
              \(expHTML)
            </div>
          </div>
        </section>

        <section class="section-block">
          <div class="container">
            <div class="specimen-rule is-section-rule" data-gsap-rule aria-hidden="true">
              <span class="rule-line"></span>
              <span class="rule-cross">+</span>
              <span class="rule-line"></span>
            </div>
            <div class="section-head" data-gsap-section>
              <div>
                <h2 class="section-title">\(eduTitle)</h2>
                <p class="section-subtitle">\(eduSub)</p>
              </div>
            </div>
            <div class="edu-grid">
              \(eduHTML)
            </div>
          </div>
        </section>

        <section class="section-block">
          <div class="container">
            <div class="specimen-rule is-section-rule" data-gsap-rule aria-hidden="true">
              <span class="rule-line"></span>
              <span class="rule-cross">+</span>
              <span class="rule-line"></span>
            </div>
            <div class="section-head" data-gsap-section>
              <div>
                <h2 class="section-title">\(toolsTitle)</h2>
              </div>
            </div>
            <div class="tools-grid">
              \(toolsHTML)
            </div>
          </div>
        </section>

        <section class="section-block">
          <div class="container">
            <div class="specimen-rule is-section-rule" data-gsap-rule aria-hidden="true">
              <span class="rule-line"></span>
              <span class="rule-cross">+</span>
              <span class="rule-line"></span>
            </div>
            <div class="section-head" data-gsap-section>
              <div>
                <h2 class="section-title">\(contactTitle)</h2>
              </div>
            </div>
            <div class="contact-links">
              <a class="contact-card" href="\(esc(profile.githubUrl))" target="_blank" rel="noopener noreferrer" data-gsap-card>
                <span class="contact-label">GitHub</span>
                <span class="contact-val">@\(esc(profile.handle)) <span class="arrow-shift" aria-hidden="true">↗</span></span>
              </a>
              <a class="contact-card" href="\(esc(profile.linkedinUrl))" target="_blank" rel="noopener noreferrer" data-gsap-card>
                <span class="contact-label">LinkedIn</span>
                <span class="contact-val">igor-morais-do-amaral <span class="arrow-shift" aria-hidden="true">↗</span></span>
              </a>
              <a class="contact-card" href="mailto:\(esc(profile.email))" data-gsap-card>
                <span class="contact-label">E-mail</span>
                <span class="contact-val">\(esc(profile.email))</span>
              </a>
            </div>
          </div>
        </section>
        """
    }

    private static func renderFooter(lang: Language, profile: Profile) -> String {
        let builtWith = lang == .pt
            ? "Igor Amaral · \(profile.location)"
            : "Igor Amaral · \(profile.location)"

        return """
        <footer class="site-footer">
          <div class="container footer-inner">
            <div class="footer-note">\(esc(builtWith))</div>
            <div class="footer-links">
              <a href="\(esc(profile.githubUrl))" target="_blank" rel="noopener noreferrer">GitHub</a>
              <a href="\(esc(profile.linkedinUrl))" target="_blank" rel="noopener noreferrer">LinkedIn</a>
              <a href="mailto:\(esc(profile.email))">\(esc(profile.email))</a>
            </div>
          </div>
        </footer>
        """
    }
}
