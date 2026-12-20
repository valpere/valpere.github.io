# frozen_string_literal: true

# Clean Markdown mirrors of portfolio pages for LLM agents.
#
# For every entry in _data/portfolio.yml writes
#   /portfolio/<slug>.md      (English, from portfolio/<slug>.md)
#   /uk/portfolio/<slug>.md   (Ukrainian, from portfolio/<slug>-ua.md)
# next to the rendered HTML, with a minimal YAML front matter (title, description, url, language).
# Written straight into _site in :post_write (same approach as polyglot_sitemap.rb, because
# jekyll-polyglot does not register localized pages separately). Idempotent: polyglot runs
# :post_write once per language and every run writes the same files.
# GH Pages safe: no external gem requires.

require "json"
require "yaml"
require "fileutils"

module Jekyll
  class MarkdownMirrors
    FRONT_MATTER_RE = /\A---\s*\n(.*?)\n---\s*\n/m

    def self.write(site)
      base = File.expand_path("_site", site.source)
      site_url = site.config["url"].to_s.chomp("/")
      entries = site.data["portfolio"] || []
      count = 0

      entries.each do |item|
        slug = item["slug"].to_s
        permalink = item["permalink"].to_s
        next if slug.empty? || permalink.empty?

        { "en" => "#{slug}.md", "uk" => "#{slug}-ua.md" }.each do |lang, file|
          src = File.join(site.source, "portfolio", file)
          next unless File.exist?(src)

          raw = File.read(src)
          match = raw.match(FRONT_MATTER_RE)
          next unless match

          meta = YAML.safe_load(match[1], permitted_classes: [Date, Time]) || {}
          body = raw[match[0].length..].strip
          prefix = lang == "uk" ? "/uk" : ""
          url = "#{site_url}#{prefix}#{permalink}"
          summary = (lang == "uk" ? item["summary_uk"] : item["summary_en"]).to_s.strip
          doc = +"---\n"
          doc << "title: #{meta["title"].to_s.to_json}\n"
          doc << "description: #{summary.to_json}\n"
          doc << "url: #{url}\n"
          doc << "language: #{lang}\n"
          doc << "---\n\n"
          doc << "# #{meta["title"]}\n\n" << body << "\n"

          out = File.join(base, prefix, permalink.chomp("/") + ".md")
          FileUtils.mkdir_p(File.dirname(out))
          File.write(out, doc)
          count += 1
        end
      end

      Jekyll.logger.info "MarkdownMirrors:", "wrote #{count} portfolio .md mirrors"
    end
  end
end

Jekyll::Hooks.register :site, :post_write do |site|
  Jekyll::MarkdownMirrors.write(site)
end
