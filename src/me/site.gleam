import blogatto/config
import blogatto/config/markdown
import blogatto/config/robots
import blogatto/config/sitemap
import blogatto/post.{type Post}
import gleam/list
import lustre/attribute
import lustre/element.{type Element}
import lustre/element/html

const site_base_path = ""

const site_url = "https://rednithin.com"

fn site_path(path: String) -> String {
  site_base_path <> path
}

pub fn config() -> config.Config(Nil) {
  let md_config =
    markdown.default()
    |> markdown.markdown_path("./blog")
    |> markdown.route_prefix("writing")

  config.new(site_url)
  |> config.output_dir("./dist")
  |> config.static_dir("./static")
  |> config.markdown(md_config)
  |> config.route("/", home_view)
  |> config.route("/writing", writing_view)
  |> config.route("/projects", projects_view)
  |> config.route("/snippets", snippets_view)
  |> config.sitemap(sitemap.new("/sitemap.xml"))
  |> config.robots(
    robots.new(site_url <> "/sitemap.xml")
    |> robots.robot(
      robots.Robot(
        user_agent: "*",
        allowed_routes: ["/"],
        disallowed_routes: [],
      ),
    ),
  )
}

// Home page with hero and experience
fn home_view(_posts: List(Post(Nil))) -> Element(Nil) {
  page_layout(title: "Nithin Reddy", page_title: "", body: [
    html.section([attribute.class("")], [
      html.div([], [
        html.h3([attribute.class("text-lg font-bold")], [
          html.text("P G Nithin Reddy"),
        ]),
        html.p([attribute.class("text-muted-foreground leading-none")], [
          html.text("Full Stack Web Developer"),
        ]),
      ]),
      html.p([], [
        html.text(
          "Currently curating the ultimate toolbelt for the AI era: FP + Datastar + SQLite + DDD. The goal? Shipping bug-free SaaS faster and more efficiently.",
        ),
        html.a(
          [attribute.href(site_path("/projects")), attribute.class("link")],
          [
            html.text("projects"),
          ],
        ),
        html.text(
          " cover SaaS, developer tools, gaming infrastructure, and systems programming.",
        ),
        html.br([]),
        html.br([]),
        html.a(
          [
            attribute.href("mailto:reddy.nithinpg@gmail.com"),
            attribute.class("link"),
          ],
          [html.text("reddy.nithinpg@gmail.com")],
        ),
        html.text(" · "),
        html.a(
          [
            attribute.href("https://www.linkedin.com/in/rednithin/"),
            attribute.class("link"),
          ],
          [html.text("linkedin")],
        ),
        html.text(" · "),
        html.a(
          [
            attribute.href("https://github.com/felstormrage"),
            attribute.class("link"),
          ],
          [html.text("github")],
        ),
        html.text(" · "),
        html.a(
          [attribute.href("https://rednithin.com"), attribute.class("link")],
          [html.text("rednithin.com")],
        ),
      ]),
    ]),
    html.div([attribute.class("")], []),
    html.section([], [
      html.h4([attribute.class("text-base font-bold")], [
        html.text("Experience"),
      ]),
      html.div([attribute.class("space-y-6")], [
        experience_item(
          "SDE-III",
          "Abnormal.ai",
          "May 2023 - Present",
          "Remote",
          "Golang, Python, React, Kafka, OpenSearch, pSQL",
          [
            "Launched Graymail for GSuite and built a parallel Go scoring service.",
            "Platformized REST APIs and webhooks to support net new use cases.",
            "Revamped REST API token management with multi-token self-serve flows and ABAC authorization.",
          ],
          "https://abnormalsecurity.com/",
        ),
        experience_item(
          "SDE-II",
          "Durianpay",
          "Dec 2021 - Jan 2023",
          "Remote",
          "Golang, Vue, Postgres, Influx, Kafka",
          [
            "Increased payment success rates with dynamic routing and an API retry mechanism.",
            "Reduced on-call resolution time with distributed tracing and a payment lifecycle dashboard.",
            "Implemented a wallet microservice with top-ups and disbursements to multiple banks.",
          ],
          "https://durianpay.id/",
        ),
        experience_item(
          "SDE-II",
          "Instamojo",
          "Jan 2019 - Dec 2021",
          "Remote",
          "React, Koa, Express, Redux, Postgres",
          [
            "Built the React SEO-optimized Storefront service with SSR and multi-theme support.",
            "Added discount links, referral programs, and abandoned cart flows.",
            "Designed RBAC to enable sub-user functionality.",
          ],
          "https://www.instamojo.com/",
        ),
        experience_item(
          "SDE Intern",
          "Mediatek",
          "Mar 2018 - Jul 2018",
          "Taipei, Taiwan",
          "React, Redux, Express, MongoDB",
          [
            "Implemented a Contractor Management System to streamline onboarding and performance evaluation.",
          ],
          "https://www.mediatek.com/",
        ),
      ]),
    ]),
  ])
}

// Writing (blog) page
fn writing_view(_posts: List(Post(Nil))) -> Element(Nil) {
  page_layout(title: "Writing", page_title: "Writing", body: [
    html.div([attribute.class("space-y-6")], [
      writing_item(
        "First Post",
        "Welcome to my blog. Here I share thoughts on web development, design, and technology.",
        "2024",
        "Technology",
      ),
      writing_item(
        "Building with Gleam",
        "Exploring the Gleam language for building scalable backend systems.",
        "2024",
        "Programming",
      ),
      writing_item(
        "The Art of Clean Code",
        "Best practices and patterns for writing maintainable code that scales.",
        "2024",
        "Software Engineering",
      ),
    ]),
  ])
}

// Projects page
fn projects_view(_posts: List(Post(Nil))) -> Element(Nil) {
  page_layout(title: "Projects", page_title: "Projects", body: [
    html.div([attribute.class("space-y-12")], [
      project_item(
        "Turnu.dev",
        "Turn-based gaming website built with Gleam.",
        "2026 - Present",
        "Gleam",
        [],
        "https://turnu.dev",
      ),
      project_item(
        "Initthyself",
        "SaaS product for influencers to sell courses and conduct one-on-one calls.",
        "2026 - Present",
        "Next.js, Turso",
        [
          "Generates around ~₹10K in monthly revenue.",
          "Backed by the @init.programmer Instagram account with around 3.7K followers.",
        ],
        "https://initthyself.com",
      ),
      project_item(
        "Incron",
        "CLI daemon that automatically runs scripts from filesystem events.",
        "Feb 2023",
        "Rust",
        [],
        "https://github.com/felstormrage/incron",
      ),
      project_item(
        "Judge",
        "Online code judge using nsjail for sandboxing.",
        "Aug 2021",
        "Axum, Rust",
        [],
        "https://github.com/felstormrage/judge",
      ),
      project_item(
        "Agni",
        "uPnP server that broadcasts presence on the local network and serves media files.",
        "Aug 2021",
        "Actix, Rust",
        [],
        "https://github.com/felstormrage/agni",
      ),
      project_item(
        "Rossa",
        "Simple HTTP server CLI that renders the filesystem over HTTP.",
        "Jun 2020",
        "Warp, Rust",
        [],
        "https://github.com/felstormrage/rossa",
      ),
      project_item(
        "Cryptic",
        "Cryptocurrency backtesting and paper trading environment with ML-assisted analysis.",
        "Apr 2019",
        "Flask, RQ, TensorFlow, PyTorch, React",
        [
          "Includes technical analysis with statistical indicators and deep learning.",
          "Computes and reports periodic market sentiment.",
        ],
        "https://github.com/felstormrage/cryptic",
      ),
      project_item(
        "Groovy UWP",
        "Windows music metadata fetcher app with 13000+ downloads.",
        "Apr 2017",
        "C#, UWP",
        [],
        "https://github.com/felstormrage/Groovy",
      ),
    ]),
  ])
}

// Snippets page
fn snippets_view(_posts: List(Post(Nil))) -> Element(Nil) {
  page_layout(title: "Snippets", page_title: "Snippets", body: [
    html.div([attribute.class("space-y-6")], [
      snippet_item(
        "useCountdown Hook",
        "A React hook for countdown timers",
        "React",
      ),
      snippet_item(
        "Tailwind Theme Config",
        "Custom Tailwind CSS configuration with design tokens",
        "CSS",
      ),
      snippet_item(
        "Gleam Type Helpers",
        "Utility functions for type-safe Gleam development",
        "Gleam",
      ),
    ]),
  ])
}

// Helper functions for chizi.dev-style components

fn experience_item(
  role: String,
  company: String,
  date: String,
  location: String,
  technologies: String,
  highlights: List(String),
  company_url: String,
) -> Element(Nil) {
  html.div(
    [
      attribute.class(
        "flex flex-col justify-between gap-2 sm:flex-row-reverse sm:gap-4",
      ),
    ],
    [
      html.p(
        [
          attribute.class(
            "text-sm sm:text-muted-foreground text-muted-foreground/70",
          ),
        ],
        [
          html.text(date),
        ],
      ),
      html.div([], [
        html.p([], [html.text(role)]),
        html.p([attribute.class("text-muted-foreground")], [
          html.a([attribute.href(company_url), attribute.class("link")], [
            html.text(company),
          ]),
          html.text(" - " <> location),
        ]),
        html.p([attribute.class("text-sm text-muted-foreground")], [
          html.text(technologies),
        ]),
        html.ul(
          [attribute.class("mt-2 space-y-1 text-sm text-muted-foreground")],
          list.map(highlights, fn(item) { html.li([], [html.text(item)]) }),
        ),
      ]),
    ],
  )
}

fn writing_item(
  title: String,
  _description: String,
  date: String,
  category: String,
) -> Element(Nil) {
  html.div(
    [
      attribute.class(
        "flex flex-col-reverse items-start justify-between gap-2 sm:flex-row",
      ),
    ],
    [
      html.div([attribute.class("")], [
        html.a([attribute.href("#"), attribute.class("w-fit")], [
          html.p([], [html.text(title)]),
        ]),
        html.p([attribute.class("text-sm text-muted-foreground")], [
          html.text(date),
        ]),
      ]),
      html.div([attribute.class("hidden h-6 grow items-center sm:flex")], [
        html.span([attribute.class("bg-border/40 h-px w-full")], []),
      ]),
      html.span(
        [attribute.class("text-xs border border-border rounded px-2 py-1")],
        [
          html.text(category),
        ],
      ),
    ],
  )
}

fn project_item(
  title: String,
  description: String,
  date: String,
  technologies: String,
  highlights: List(String),
  url: String,
) -> Element(Nil) {
  html.div([attribute.class("relative flex flex-col gap-6 lg:flex-row")], [
    html.a(
      [
        attribute.href(url),
        attribute.class("group top-20 h-fit lg:sticky lg:flex-1"),
      ],
      [
        html.div([attribute.class("bg-muted rounded-md aspect-video")], []),
        html.div(
          [attribute.class("mt-2 flex items-center justify-between gap-2")],
          [
            html.h4([attribute.class("text-base font-bold")], [html.text(title)]),
            html.p(
              [
                attribute.class(
                  "text-muted-foreground lg:opacity-0 group-hover:lg:opacity-100",
                ),
              ],
              [
                html.text("Case study →"),
              ],
            ),
          ],
        ),
      ],
    ),
    html.div([attribute.class("lg:flex-1")], [
      html.p([], [html.text(description)]),
      html.p([attribute.class("text-sm text-muted-foreground mt-4")], [
        html.text(technologies),
      ]),
      html.p([attribute.class("text-sm text-muted-foreground mt-4")], [
        html.text(date),
      ]),
      html.ul(
        [attribute.class("mt-3 space-y-1 text-sm text-muted-foreground")],
        list.map(highlights, fn(item) { html.li([], [html.text(item)]) }),
      ),
    ]),
  ])
}

fn snippet_item(
  title: String,
  description: String,
  language: String,
) -> Element(Nil) {
  html.a([attribute.href("#"), attribute.class("block group")], [
    html.div(
      [attribute.class("flex flex-col justify-between gap-2 sm:flex-row")],
      [
        html.div([], [
          html.p([attribute.class("font-medium group-hover:text-primary")], [
            html.text(title),
          ]),
          html.p([attribute.class("text-sm text-muted-foreground")], [
            html.text(description),
          ]),
        ]),
        html.span([attribute.class("text-xs text-muted-foreground")], [
          html.text(language),
        ]),
      ],
    ),
  ])
}

fn page_layout(
  title title: String,
  page_title _page_title: String,
  body body: List(Element(Nil)),
) -> Element(Nil) {
  html.html([attribute.lang("en")], [
    html.head([], [
      html.meta([attribute.charset("utf-8")]),
      html.meta([
        attribute.name("viewport"),
        attribute.content("width=device-width, initial-scale=1"),
      ]),
      html.title([], title),
      html.link([
        attribute.rel("stylesheet"),
        attribute.href(site_path("/style.css")),
      ]),
    ]),
    html.body([attribute.class("bg-background text-foreground")], [
      html.div([attribute.class("container page-shell")], [
        // Header with navigation
        html.header(
          [
            attribute.class(
              "flex flex-wrap items-center justify-between gap-x-20 gap-y-4",
            ),
          ],
          [
            html.div([attribute.class("flex items-center gap-2")], [
              html.a(
                [attribute.href(site_path("/")), attribute.class("relative")],
                [
                  html.img([
                    attribute.src(
                      "data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 28 28'%3E%3Crect width='28' height='28' fill='%23333'/%3E%3C/svg%3E",
                    ),
                    attribute.alt("Profile"),
                    attribute.class("rounded-sm"),
                    attribute.width(28),
                    attribute.height(28),
                  ]),
                ],
              ),
            ]),
            html.nav(
              [
                attribute.class(
                  "flex w-full max-w-sm justify-between gap-5 text-sm sm:w-fit",
                ),
              ],
              [
                html.a(
                  [
                    attribute.href(site_path("/")),
                    attribute.class("link w-fit"),
                  ],
                  [
                    html.text("Index"),
                  ],
                ),
                html.a(
                  [
                    attribute.href(site_path("/writing")),
                    attribute.class("link w-fit"),
                  ],
                  [
                    html.text("Writing"),
                  ],
                ),
                html.a(
                  [
                    attribute.href(site_path("/projects")),
                    attribute.class("link w-fit"),
                  ],
                  [
                    html.text("Projects"),
                  ],
                ),
                html.a(
                  [
                    attribute.href(site_path("/snippets")),
                    attribute.class("link w-fit"),
                  ],
                  [
                    html.text("Snippets"),
                  ],
                ),
              ],
            ),
          ],
        ),
        // Main content
        html.main([attribute.class("flex flex-1 flex-col gap-12")], body),
        // Footer
        html.footer([attribute.class("site-footer")], [
          html.p([attribute.class("site-time text-sm")], [
            html.text("IST --:--"),
          ]),
          html.p([attribute.class("text-muted-foreground text-sm")], [
            html.text("Bangalore - 560100"),
          ]),
        ]),
        html.script([attribute.src(site_path("/clock.js"))], ""),
      ]),
    ]),
  ])
}
