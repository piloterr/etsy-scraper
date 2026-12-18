<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Etsy Scraper API by Piloterr – scrape Etsy data as JSON" width="100%"></a>
</p>

# Etsy Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Etsy Scraper API** lets you extract public data from Etsy as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Etsy Listing API** — Retrieve one Etsy listing by URL or listing id.
- **Etsy Search API** — Search Etsy listings by keyword, search URL, or shop URL.

Use it for price monitoring, assortment tracking, competitor analysis, product research or catalog enrichment.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Etsy Listing API](#etsy-listing-api) | `/v2/etsy/listing` | 100 | Retrieve one Etsy listing by URL or listing id. |
| [Etsy Search API](#etsy-search-api) | `/v2/etsy/search` | 100 | Search Etsy listings by keyword, search URL, or shop URL. |

## Table of contents

- [How it works](#how-it-works)
- [Etsy Listing API](#etsy-listing-api)
- [Etsy Search API](#etsy-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Etsy Listing API

Retrieve one Etsy listing by URL or listing id.

`GET | POST https://api.piloterr.com/v2/etsy/listing` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Etsy listing URL or numeric listing id. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/etsy/listing",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.etsy.com/listing/4325622429/handmade-ceramic-mug-natural-white",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type EtsyListing = {
  url?: string;
  name?: string;
  tags?: string[];
  image?: string;
  price?: number;
  state?: string;
  images?: string[];
  shop_id?: number;
  currency?: string;
  quantity?: number;
  shop_url?: string;
  materials?: string[];
  shop_name?: string;
  created_at?: string;
  listing_id?: number;
  ships_from?: string;
  updated_at?: string;
  description?: string;
  is_sold_out?: boolean;
  price_display?: string;
  favorites_count?: number;
};

const params = new URLSearchParams({
  "query": "https://www.etsy.com/listing/4325622429/handmade-ceramic-mug-natural-white",
});

const response = await fetch(`https://api.piloterr.com/v2/etsy/listing?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as EtsyListing;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/etsy/listing
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.etsy.com/listing/4325622429/handmade-ceramic-mug-natural-white"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://www.etsy.com/listing/4325622429/handmade-ceramic-mug-natural-white",
  "name": "Handmade Ceramic Mug / Natural White Speckled Glaze / Wheel-Thrown Pottery Coffee Cup",
  "tags": [
    "mug",
    "tea"
  ],
  "image": "https://i.etsystatic.com/58289565/r/il/58f948/8573616712/il_fullxfull.8573616712_bxuv.jpg",
  "price": 48.16,
  "state": "active",
  "images": [
    "https://i.etsystatic.com/58289565/r/il/58f948/8573616712/il_fullxfull.8573616712_bxuv.jpg"
  ],
  "shop_id": 58289565,
  "currency": "EUR",
  "quantity": 7,
  "shop_url": "https://www.etsy.com/shop/HanahKinchinCeramics",
  "materials": [
    "Ceramic"
  ],
  "shop_name": "HanahKinchinCeramics",
  "created_at": "2026-12-06",
  "listing_id": 4325622429,
  "ships_from": "GB",
  "updated_at": "2026-12-06",
  "description": "This mug would make a lovely addition to anyone's homeware collection. Hand-thrown with speckled stoneware clay and finished in a rustic …",
  "is_sold_out": false,
  "price_display": "€48.16",
  "favorites_count": 144
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string |  |
| `name` | string |  |
| `tags` | string[] |  |
| `image` | string |  |
| `price` | number |  |
| `state` | string |  |
| `images` | string[] |  |
| `shop_id` | integer |  |
| `currency` | string |  |
| `quantity` | integer |  |
| `shop_url` | string |  |
| `materials` | string[] |  |
| `shop_name` | string |  |
| `created_at` | string |  |
| `listing_id` | integer |  |
| `ships_from` | string |  |
| `updated_at` | string |  |
| `description` | string |  |
| `is_sold_out` | boolean |  |
| `price_display` | string |  |
| `favorites_count` | integer |  |

## Etsy Search API

Search Etsy listings by keyword, search URL, or shop URL.

`GET | POST https://api.piloterr.com/v2/etsy/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword, Etsy search URL, or shop URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/etsy/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "ceramic mug",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type EtsySearch = {
  results?: {
    url?: string;
    name?: string;
    image?: string;
    price?: number;
    currency?: string;
    shop_url?: string;
    shop_name?: string;
    created_at?: string;
    listing_id?: number;
    price_display?: string;
    favorites_count?: unknown;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "ceramic mug",
});

const response = await fetch(`https://api.piloterr.com/v2/etsy/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as EtsySearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/etsy/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "ceramic mug"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://www.etsy.com/listing/1127356977/floral-handmade-ceramic-tea-coffee-huge",
      "name": "Floral imprint huge ceramic Mug, 8 dl, nature inspired mug",
      "image": "https://i.etsystatic.com/29242699/r/il/937449/7997371282/il_fullxfull.7997371282_oeu1.jpg",
      "price": 76,
      "currency": "EUR",
      "shop_url": "https://www.etsy.com/shop/Ceramicmugandflowers",
      "shop_name": "Ceramicmugandflowers",
      "created_at": "2021-11-24",
      "listing_id": 1127356977,
      "price_display": "€ 76.00",
      "favorites_count": null
    }
  ],
  "pagination": {
    "next": "https://www.etsy.com/search?q=ceramic+mug&page=2",
    "page": 1,
    "per_page": 24,
    "total_pages": null,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].currency` | string |  |
| `results[].shop_url` | string |  |
| `results[].shop_name` | string |  |
| `results[].created_at` | string |  |
| `results[].listing_id` | integer |  |
| `results[].price_display` | string |  |
| `results[].favorites_count` | null |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | null |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Listing | Search |
|---|---|---|
| cURL (Bash) | [`listing`](examples/curl/listing.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`listing`](examples/php/listing.php) | [`search`](examples/php/search.php) |
| C# | [`listing`](examples/csharp/Listing.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`listing`](examples/go/listing.go) | [`search`](examples/go/search.go) |
| Java | [`listing`](examples/java/ListingExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`listing`](examples/ruby/listing.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`listing`](examples/nodejs/listing.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Price monitoring** — Track prices, promotions and availability over time to react to competitors.
- **Assortment & catalog tracking** — Follow new products, delisted items and category changes.
- **Competitor analysis** — Benchmark ranges, brands and positioning across retailers.
- **Product research** — Spot best-sellers and trends from search results.
- **Catalog enrichment** — Pull titles, images and attributes into your PIM or marketplace listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Etsy plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Etsy?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/etsy/listing` **100**, `/v2/etsy/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Etsy API return?

Each endpoint returns structured JSON: **Etsy Listing** — `url`, `name`, `tags`, `image`, `price`, `state`; **Etsy Search** — `results[]`, `results[].url`, `results[].name`, `results[].image`, `results[].price`, `results[].currency`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [About You Scraper API](https://github.com/piloterr/aboutyou-scraper)
- [Action Scraper API](https://github.com/piloterr/action-scraper)
- [Adidas Scraper API](https://github.com/piloterr/adidas-scraper)
- [Aeromotors Scraper API](https://github.com/piloterr/aeromotors-scraper)
- [Aldi Scraper API](https://github.com/piloterr/aldi-scraper)
- [Alibaba Scraper API](https://github.com/piloterr/alibaba-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Etsy is a trademark of its respective owner. This repository is not affiliated with or endorsed by Etsy. Examples are released under the MIT license.</sub>
