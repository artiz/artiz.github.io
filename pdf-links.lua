-- pandoc Lua filter used by generate_pdf.sh.
-- Relative links (e.g. FullExperience.md, assets/photo.jpg) would otherwise be
-- resolved by WeasyPrint against the build directory and baked into the PDF
-- as file:///<local path>, which is dead for readers and leaks the build
-- machine's paths. Rewrite them to absolute URLs on the published site.
-- Only link targets (Markdown links and raw-HTML href) are touched; image
-- sources stay relative so they are still embedded from the local checkout.

local site = "https://artiz.github.io/"

local function absolute(url)
  -- leave absolute URLs, scheme links (mailto:, tel:, ...), anchors and
  -- protocol-relative URLs alone
  if url == "" or url:match("^[%a][%w+.-]*:") or url:match("^#") or url:match("^//") then
    return url
  end
  local path, rest = url:match("^([^?#]*)(.*)$")
  path = path:gsub("^%./", ""):gsub("^/", "")
  -- Jekyll (jekyll-relative-links) publishes Markdown pages as .html;
  -- README.md is the site index
  if path == "README.md" then
    path = ""
  else
    path = path:gsub("%.md$", ".html")
  end
  return site .. path .. rest
end

function Meta(meta)
  if meta["site-url"] then
    site = pandoc.utils.stringify(meta["site-url"]):gsub("/*$", "/")
  end
end

local function rewrite_html(text)
  return (text:gsub('(href%s*=%s*)(["\'])(.-)%2', function(attr, q, url)
    return attr .. q .. absolute(url) .. q
  end))
end

local function Link(el)
  el.target = absolute(el.target)
  return el
end

local function Raw(el)
  if el.format == "html" then
    el.text = rewrite_html(el.text)
    return el
  end
end

-- run Meta first so a site-url override applies to every link
return {
  { Meta = Meta },
  { Link = Link, RawInline = Raw, RawBlock = Raw },
}
