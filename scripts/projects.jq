#  projects.json -> the static markup injected into index.html by scripts/build.sh

def esc: if . == null then "" else (tostring | @html) end;

def card_arrow:
  "<svg fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" viewBox=\"0 0 24 24\" aria-hidden=\"true\"><path stroke-linecap=\"round\" stroke-linejoin=\"round\" d=\"M17 8l4 4m0 0l-4 4m4-4H3\"/></svg>";

def split_arrow:
  "<svg width=\"16\" height=\"16\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" viewBox=\"0 0 24 24\" aria-hidden=\"true\"><path stroke-linecap=\"round\" stroke-linejoin=\"round\" d=\"M7 17L17 7M17 7H7M17 7v10\"/></svg>";

def href: (.demo // .repo // "#") | esc;

def single:
  [ "        <article class=\"card reveal\">",
    (if .tag then "          <span class=\"card-tag\">\(.tag | esc)</span>" else empty end),
    "          <h3 class=\"card-title\">\(.name | esc)</h3>",
    "          <p class=\"card-desc\">\(.description | esc)</p>",
    "          <a href=\"\(href)\" class=\"card-link\">",
    "            Visit site",
    "            \(card_arrow)",
    "          </a>",
    "        </article>"
  ] | join("\n");

def half($side):
  [ "            <a href=\"\(href)\" class=\"split-half \($side)\" aria-label=\"Visit \(.name | esc)\">",
    (if .label then "              <span class=\"split-label\">\(.label | esc)</span>" else empty end),
    "              <span class=\"split-title\">\(.name | esc)</span>",
    "              <span class=\"split-arrow\">\(split_arrow)</span>",
    "            </a>"
  ] | join("\n");

def double:
  [ "        <article class=\"card double reveal\">",
    "          <div class=\"split-container\">",
    (.split[0] | half("left")),
    (.split[1] | half("right")),
    "          </div>",
    (if .description then "          <div class=\"shared-desc\">\(.description | esc)</div>" else empty end),
    "        </article>"
  ] | join("\n");

map(if .split then double else single end) | join("\n")
