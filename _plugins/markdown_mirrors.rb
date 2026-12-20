# frozen_string_literal: true

# Machine-readable layer for LLM agents: Markdown mirrors of portfolio pages and /cases.json.
#
# For every entry in _data/portfolio.yml writes
#   /portfolio/<slug>.md      (English, from portfolio/<slug>.md)
#   /uk/portfolio/<slug>.md   (Ukrainian, from portfolio/<slug>-ua.md)
# next to the rendered HTML (plus a "Case summary" section for entries in _data/cases.yml and one
# bilingual /cases.json with the structured case records), with a minimal YAML front matter (title, description, url, language).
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
      cases = (site.data["cases"] || []).to_h { |c| [c["slug"], c] }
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
          doc << "# #{meta["title"]}\n\n"
          doc << case_summary(cases[slug], lang) if cases[slug]
          doc << body << "\n"

          out = File.join(base, prefix, permalink.chomp("/") + ".md")
          FileUtils.mkdir_p(File.dirname(out))
          File.write(out, doc)
          count += 1
        end
      end

      write_cases_json(base, site_url, entries, cases)
      Jekyll.logger.info "MarkdownMirrors:", "wrote #{count} portfolio .md mirrors and cases.json"
    end

    def self.case_summary(c, lang)
      l = lang == "uk" ? "uk" : "en"
      labels = if l == "uk"
                 %w[Бізнес-біль Потік Формула\ чистого\ ROI Результат Системи Галузь\ і\ тип\ процесу]
               else
                 ["Business pain", "Flow", "Net ROI formula", "Outcome", "Systems", "Industry and process type"]
               end
      out = +"## #{l == "uk" ? "Кейс коротко" : "Case summary"}\n\n"
      out << "- **#{labels[0]}:** #{c["problem_#{l}"]}\n"
      out << "- **#{labels[1]}:** #{c["flow_#{l}"]}\n"
      out << "- **#{labels[2]}:** #{c["roi_formula_#{l}"]}\n"
      out << "- **#{labels[3]}:** #{c["outcome_#{l}"]}\n"
      out << "- **#{labels[4]}:** #{Array(c["systems"]).join(", ")}\n"
      out << "- **#{labels[5]}:** #{c["industry"]} / #{c["process_type"]}\n\n"
      out
    end

    # One bilingual file for sync with the freelance agent and /scan/: every field of the case record
    # plus the page URLs derived from the portfolio permalink.
    def self.write_cases_json(base, site_url, entries, cases)
      list = entries.filter_map do |item|
        c = cases[item["slug"]]
        next unless c

        title_en = item["client"].to_s.split(" — ", 2).last
        title_uk = (item["client_uk"] || item["client"]).to_s.split(" — ", 2).last
        {
          "id" => c["id"],
          "title" => { "en" => title_en, "uk" => title_uk },
          "url_en" => "#{site_url}#{item["permalink"]}",
          "url_uk" => "#{site_url}/uk#{item["permalink"]}",
          "industry" => c["industry"],
          "process_type" => c["process_type"],
          "vertical" => c["vertical"],
          "problem" => { "en" => c["problem_en"], "uk" => c["problem_uk"] },
          "flow" => { "en" => c["flow_en"], "uk" => c["flow_uk"] },
          "systems" => c["systems"],
          "roi_formula" => { "en" => c["roi_formula_en"], "uk" => c["roi_formula_uk"] },
          "outcome" => { "en" => c["outcome_en"], "uk" => c["outcome_uk"] }
        }
      end
      File.write(File.join(base, "cases.json"), JSON.pretty_generate({ "cases" => list }) + "\n")
    end
  end
end

Jekyll::Hooks.register :site, :post_write do |site|
  Jekyll::MarkdownMirrors.write(site)
end
