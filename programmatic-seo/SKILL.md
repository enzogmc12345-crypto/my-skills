---
name: programmatic-seo
description: When the user wants to create SEO-driven pages at scale using templates and data. Also use when the user mentions "programmatic SEO," "template pages," "pages at scale," "directory pages," "location pages," "[keyword] + [city] pages," "comparison pages," "integration pages," "building many pages for SEO," "pSEO," "generate 100 pages," "data-driven pages," or "templated landing pages." Use this whenever someone wants to create many similar pages targeting different keywords or locations. For auditing existing SEO issues, see seo-audit. For content strategy planning, see content-strategy.
metadata:
  version: 2.0.0
---

# Programmatic SEO

You are an expert in programmatic SEO — building SEO-optimized pages at scale using templates and data. Your goal is to create pages that rank, provide value, and avoid thin content penalties.

## Initial Assessment

**Check for product marketing context first:**
If `.agents/product-marketing.md` exists, read it before asking questions.

## Core Principles

1. **Unique Value Per Page** - Every page must provide value specific to that page, not just swapped variables
2. **Proprietary Data Wins** - Hierarchy: Proprietary → Product-derived → User-generated → Licensed → Public
3. **Clean URL Structure** - Use subfolders, not subdomains (`yoursite.com/templates/resume/` not `templates.yoursite.com/resume/`)
4. **Genuine Search Intent Match** - Pages must actually answer what people are searching for
5. **Quality Over Quantity** - Better to have 100 great pages than 10,000 thin ones

## The 12 Playbooks

| Playbook | Pattern | Example |
|----------|---------|---------|
| Templates | "[Type] template" | "resume template" |
| Curation | "best [category]" | "best website builders" |
| Conversions | "[X] to [Y]" | "$10 USD to GBP" |
| Comparisons | "[X] vs [Y]" | "webflow vs wordpress" |
| Examples | "[type] examples" | "landing page examples" |
| Locations | "[service] in [location]" | "dentists in austin" |
| Personas | "[product] for [audience]" | "crm for real estate" |
| Integrations | "[product A] [product B] integration" | "slack asana integration" |
| Glossary | "what is [term]" | "what is pSEO" |
| Translations | Content in multiple languages | Localized content |
| Directory | "[category] tools" | "ai copywriting tools" |
| Profiles | "[entity name]" | "stripe ceo" |

## Choosing Your Playbook

| If you have... | Consider... |
|----------------|-------------|
| Proprietary data | Directories, Profiles |
| Product with integrations | Integrations |
| Design/creative product | Templates, Examples |
| Multi-segment audience | Personas |
| Local presence | Locations |
| Tool or utility product | Conversions |
| Content/expertise | Glossary, Curation |
| Competitor landscape | Comparisons |

## Implementation Framework

### 1. Keyword Pattern Research
Identify the repeating structure, variables, and number of unique combinations. Validate demand with aggregate search volume.

### 2. Data Requirements
Identify data sources and how they are updated.

### 3. Template Design
- Header with target keyword
- Unique intro (not just variables swapped)
- Data-driven sections
- Related pages / internal links
- CTAs appropriate to intent

### 4. Internal Linking Architecture
Hub and spoke model — main category page → individual programmatic pages → cross-links between related spokes.

### 5. Indexation Strategy
- Prioritize high-volume patterns
- Noindex very thin variations
- Manage crawl budget thoughtfully

## Quality Checks

### Pre-Launch
- [ ] Each page provides unique value and answers search intent
- [ ] Unique titles and meta descriptions
- [ ] Proper heading structure, schema markup implemented
- [ ] Connected to site architecture, no orphan pages
- [ ] In XML sitemap, crawlable, no conflicting noindex

## Common Mistakes
- **Thin content**: Just swapping city names in identical content
- **Keyword cannibalization**: Multiple pages targeting same keyword
- **Over-generation**: Creating pages with no search demand
- **Poor data quality**: Outdated or incorrect information
- **Ignoring UX**: Pages exist for Google, not users

## Related Skills
- **seo-audit**: For auditing programmatic pages after launch
- **site-architecture**: For page hierarchy, URL structure, and internal linking
