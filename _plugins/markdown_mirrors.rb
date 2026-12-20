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
      count += write_data_pages(site, base, site_url)
      Jekyll.logger.info "MarkdownMirrors:", "wrote #{count} .md mirrors and cases.json"
    end

    # Write one mirror: YAML front matter (title, description, url, language) + body.
    def self.emit(base, rel_path, site_url, lang, url_path, title, description, body)
      prefix = lang == "uk" ? "/uk" : ""
      doc = +"---\n"
      doc << "title: #{title.to_s.to_json}\n"
      doc << "description: #{description.to_s.strip.to_json}\n"
      doc << "url: #{site_url}#{prefix}#{url_path}\n"
      doc << "language: #{lang}\n"
      doc << "---\n\n# #{title}\n\n#{body.strip}\n"
      out = File.join(base, prefix, rel_path)
      FileUtils.mkdir_p(File.dirname(out))
      File.write(out, doc)
    end

    # Pages whose copy lives in _data: /audit.md and /uk/audit.md (more are added with their pages).
    def self.write_data_pages(site, base, site_url)
      n = 0
      %w[en uk].each do |l|
        n += 1 if write_audit(site, base, site_url, l)
        n += 1 if write_scan(site, base, site_url, l)
        n += write_verticals(site, base, site_url, l)
        n += 1 if write_home(site, base, site_url, l)
      end
      n
    end

    # The scan itself is client-side JS; the mirror states its model so an agent can reproduce the arithmetic.
    def self.write_scan(site, base, site_url, l)
      sc = site.data["scan"]
      return false unless sc

      u = sc["ui"]
      lines = [u["lede_#{l}"], ""]
      lines << "#{l == "uk" ? "Інтерактивна сторінка" : "Interactive page"}: #{site_url}#{l == "uk" ? "/uk" : ""}/scan/"
      lines << ""
      lines << "## #{l == "uk" ? "Питання" : "Questions"}"
      lines << ""
      sc["steps"].each_with_index do |s, i|
        opts = s["options"].map { |o| o[l] }.join(" · ")
        lines << "#{i + 1}. **#{s["q_#{l}"]}** (#{opts})"
      end
      lines << ""
      lines << "## #{l == "uk" ? "Як рахується результат" : "How the result is counted"}"
      lines << ""
      lines << (l == "uk" ? "Години на місяць = годин ручної роботи на тиждень × 4,33 × середня частка автоматизованого серед обраних операцій." : "Hours per month = hours of manual work per week × 4.33 × the average automatable share of the chosen operations.")
      lines << ""
      sc["steps"].find { |s| s["id"] == "ops" }["options"].each do |o|
        lines << "- #{o[l]}: #{(o["share"] * 100).round}% (#{o["kind"]})"
      end
      lines << ""
      lines << "#{l == "uk" ? "Архітектура" : "Architecture"}: #{u["arch_code_#{l}"]} / #{u["arch_ai_#{l}"]} / #{u["arch_hybrid_#{l}"]}."
      title = l == "uk" ? "Експрес-скан автоматизації" : "Automation Scan"
      emit(base, "scan.md", site_url, l, "/scan/", title, u["lede_#{l}"], lines.join("\n"))
      true
    end

    # /index.md and /uk/index.md: positioning, "first on myself" systems, how we work, FAQ.
    def self.write_home(site, base, site_url, l)
      h = site.data["home"]
      return false unless h

      prefix = l == "uk" ? "/uk" : ""
      h1 = "#{h["h1a_#{l}"]} #{h["h1b_#{l}"]}".gsub("&#8209;", "-")
      lines = [h["lede_#{l}"], ""]
      lines << "- #{l == "uk" ? "Експрес-скан процесу" : "Express process scan"}: #{site_url}#{prefix}/scan/"
      lines << "- #{l == "uk" ? "Замовити аудит + PoC" : "Order the audit + PoC"}: #{site_url}#{prefix}/audit/"
      lines << ""
      lines << "## #{h["dogfood_h_#{l}"]}"
      lines << ""
      lines << h["dogfood_lede_#{l}"]
      lines << ""
      h["dogfood"].each do |d|
        name = d["url"].to_s.empty? ? d["title_#{l}"] : "[#{d["title_#{l}"]}](#{site_url}#{prefix}#{d["url"]})"
        lines << "- **#{name}:** #{d["body_#{l}"]}"
      end
      lines << ""
      lines << "## #{h["cases_h_#{l}"]}"
      lines << ""
      portfolio = (site.data["portfolio"] || []).to_h { |x| [x["slug"], x] }
      (site.data["cases"] || []).each do |c|
        item = portfolio[c["slug"]]
        title = (l == "uk" ? (item["client_uk"] || item["client"]) : item["client"]).to_s.split(" — ", 2).last
        lines << "- **[#{title}](#{site_url}#{prefix}#{item["permalink"]}):** #{c["outcome_#{l}"]}"
      end
      lines << ""
      lines << "## #{h["how_h_#{l}"]}"
      lines << ""
      h["how"].each_with_index { |x, i| lines << "#{i + 1}. **#{x["title_#{l}"]}.** #{x["body_#{l}"]}" }
      lines << ""
      lines << "## FAQ"
      lines << ""
      (site.data.dig("faq", "home") || []).each do |f|
        lines << "**#{f["q_#{l}"]}** #{f["a_#{l}"]}"
        lines << ""
      end
      emit(base, "index.md", site_url, l, "/", h1, h["lede_#{l}"], lines.join("\n"))
      true
    end

    # /for/<id>.md: the vertical's copy plus its cases (pain, flow, outcome) from _data/cases.yml.
    def self.write_verticals(site, base, site_url, l)
      verticals = site.data["verticals"] || []
      cases = site.data["cases"] || []
      portfolio = (site.data["portfolio"] || []).to_h { |p| [p["slug"], p] }
      verticals.each do |v|
        lines = [v["lede_#{l}"], "", "## #{l == "uk" ? "Що автоматизуємо" : "What gets automated"}", ""]
        v["automates_#{l}"].each { |x| lines << "- #{x}" }
        lines << ""
        lines << "## #{l == "uk" ? "Кейси" : "Cases"}"
        lines << ""
        cases.select { |c| c["vertical"] == v["id"] }.each do |c|
          item = portfolio[c["slug"]]
          title = (l == "uk" ? (item["client_uk"] || item["client"]) : item["client"]).to_s.split(" — ", 2).last
          prefix = l == "uk" ? "/uk" : ""
          lines << "### [#{title}](#{site_url}#{prefix}#{item["permalink"]})"
          lines << ""
          lines << "- **#{l == "uk" ? "Бізнес-біль" : "Business pain"}:** #{c["problem_#{l}"]}"
          lines << "- **#{l == "uk" ? "Потік" : "Flow"}:** #{c["flow_#{l}"]}"
          lines << "- **#{l == "uk" ? "Результат" : "Outcome"}:** #{c["outcome_#{l}"]}"
          lines << ""
        end
        emit(base, "for/#{v["id"]}.md", site_url, l, "/for/#{v["id"]}/", v["h1_#{l}"], v["lede_#{l}"], lines.join("\n"))
      end
      verticals.size
    end

    def self.write_audit(site, base, site_url, l)
      a = site.data["audit"]
      o = site.data.dig("offer", "audit")
      return false unless a && o

      lines = []
      lines << (a["lede_#{l}"]).to_s
      lines << ""
      lines << "- **#{l == "uk" ? "Обсяг" : "Scope"}:** #{a["scope_#{l}"]}"
      lines << "- **#{l == "uk" ? "Термін" : "Time"}:** #{o["days_#{l}"]}"
      lines << "- **#{l == "uk" ? "Орієнтир ціни" : "Price guide"}:** #{o["currency"]}#{o["price_from"]}–#{o["price_to"]}"
      lines << ""
      lines << "## #{a["artifacts_h_#{l}"]}"
      lines << ""
      a["artifacts"].each_with_index do |x, i|
        lines << "#{i + 1}. **#{x["title_#{l}"]}.** #{x["body_#{l}"]}"
      end
      lines << ""
      lines << "## #{a["how_h_#{l}"]}"
      lines << ""
      a["how"].each_with_index { |x, i| lines << "#{i + 1}. #{x[l]}" }
      lines << ""
      lines << "## FAQ"
      lines << ""
      (site.data.dig("faq", "audit") || []).each do |f|
        lines << "**#{f["q_#{l}"]}** #{f["a_#{l}"]}"
        lines << ""
      end
      title = l == "uk" ? "Технічний аудит автоматизації + PoC" : "Technical Automation Audit + PoC"
      desc = l == "uk" ? a["lede_uk"] : a["lede_en"]
      emit(base, "audit.md", site_url, l, "/audit/", title, desc, lines.join("\n"))
      true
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
