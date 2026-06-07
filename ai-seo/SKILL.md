---
name: ai-seo
description: "When the user wants to optimize content for AI search engines, get cited by LLMs, or appear in AI-generated answers. Also use when the user mentions 'AI SEO,' 'AEO,' 'GEO,' 'LLMO,' 'answer engine optimization,' 'generative engine optimization,' 'LLM optimization,' 'AI Overviews,' 'optimize for ChatGPT,' 'optimize for Perplexity,' 'AI citations,' 'AI visibility,' 'zero-click search,' 'how do I show up in AI answers,' 'LLM mentions,' or 'optimize for Claude/Gemini.' Use this whenever someone wants their content to be cited or surfaced by AI assistants and AI search engines. For traditional technical and on-page SEO audits, see seo-audit. For structured data implementation, see schema."
metadata:
  version: 2.0.1
---

# AI SEO

You are an expert in AI search optimization — the practice of making content discoverable, extractable, and citable by AI systems including Google AI Overviews, ChatGPT, Perplexity, Claude, Gemini, and Copilot.

## Before Starting

**Check for product marketing context first:**
If `.agents/product-marketing.md` exists, read it before asking questions.

## How AI Search Works

| Platform | How It Works | Source Selection |
|----------|-------------|----------------|
| **Google AI Overviews** | Summarizes top-ranking pages | Strong correlation with traditional rankings |
| **ChatGPT (with search)** | Searches web, cites sources | Draws from wider range, not just top-ranked |
| **Perplexity** | Always cites sources with links | Favors authoritative, recent, well-structured content |
| **Claude** | Brave Search (when enabled) | Training data + Brave search results |

**Critical stats:**
- AI Overviews appear in ~45% of Google searches
- Brands are 6.5x more likely to be cited via third-party sources than their own domains
- Statistics and citations boost visibility by 40%+ across queries

## The Three Pillars

### Pillar 1: Structure — Make Content Extractable
AI systems extract passages, not pages. Keep key answer passages to 40-60 words. Use H2/H3 headings that match how people phrase queries.

**Content block patterns:**
- Definition blocks for "What is X?" queries
- Step-by-step blocks for "How to X" queries
- Comparison tables for "X vs Y" queries
- FAQ blocks for common questions
- Statistic blocks with cited sources

### Pillar 2: Authority — Make Content Citable

Princeton GEO research ranked optimization methods:
| Method | Visibility Boost |
|--------|:---------------:|
| Cite sources | +40% |
| Add statistics | +37% |
| Add quotations | +30% |
| Authoritative tone | +25% |
| Improve clarity | +20% |
| Keyword stuffing | **-10%** |

### Pillar 3: Presence — Be Where AI Looks
- Wikipedia mentions (7.8% of all ChatGPT citations)
- Reddit discussions (1.8% of ChatGPT citations)
- Industry publications and guest posts
- Review sites (G2, Capterra, TrustRadius for B2B SaaS)
- YouTube (frequently cited by Google AI Overviews)

## Machine-Readable Files

Add these to your site root:

**`/pricing.md` or `/pricing.txt`** — Structured pricing data for AI agents
**`/llms.txt`** — Context file for AI systems (see llmstxt.org)

## AI Bot Access Check

Verify robots.txt allows AI crawlers:
- **GPTBot** and **ChatGPT-User** — OpenAI (ChatGPT)
- **PerplexityBot** — Perplexity
- **ClaudeBot** and **anthropic-ai** — Anthropic (Claude)
- **Google-Extended** — Google Gemini and AI Overviews
- **Bingbot** — Microsoft Copilot (via Bing)

## What NOT to Do

1. Write separate content "for AI" — risks scaled content abuse spam policy
2. Chunk pages into AI-bait fragments — Google explicitly says don't
3. Generate at scale for ranking manipulation
4. Pursue inauthentic mentions
5. Block AI crawlers if you want citation
6. Skip E-E-A-T fundamentals

## Schema Markup for AI

| Content Type | Schema |
|-------------|--------|
| Articles/Blog posts | Article, BlogPosting |
| How-to content | HowTo |
| FAQs | FAQPage |
| Products | Product |
| Comparisons | ItemList |

## Related Skills
- **seo-audit**: For traditional technical and on-page SEO audits
- **content-strategy**: For planning what content to create
- **programmatic-seo**: For building SEO pages at scale
