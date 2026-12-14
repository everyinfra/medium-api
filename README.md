# Medium API

[English](#english) · [中文](#中文)

## English

This repo reads public Medium data with Python or curl. You can read the articles under a tag, an author's articles, and a publication's articles. You need one EveryInfra API key. You do not need a Medium account or cookie. The same API also works as an MCP tool in Claude and Cursor. Billing is per call: these 3 capabilities cost $1.39 per 1,000 calls (about $0.0014 per call). Failed calls and empty results are not charged. The EveryInfra Medium API has 3 capabilities, all listed on the platform page: <https://everyinfra.com/en/medium-api?utm_source=github&utm_medium=example_repo&utm_campaign=medium-api&utm_content=en_intro>

### Quick start

```bash
git clone https://github.com/everyinfra/medium-api.git
cd medium-api
pip install -r requirements.txt
export EVERYINFRA_API_KEY=<your API key>
python main.py tag programming --out tag.csv
python main.py author medium --out author.csv
python main.py publication better-programming --out publication.csv
```

- For `tag`, pass a tag slug (for example machine-learning); it is not a full-text search. For `author`, pass the author's handle or profile link. For `publication`, pass the publication's slug or link.
- Without `--out`, the command prints the first 3 rows as JSON. With `--out`, it saves a .csv or .json file. The CSV has a BOM, so Excel opens it without garbled text.
- Register at everyinfra.com, then create the API key in the console. Steps: <https://everyinfra.com/en/docs?utm_source=github&utm_medium=example_repo&utm_campaign=medium-api&utm_content=en_quickstart#quickstart>

### curl

```bash
curl -X POST https://api.everyinfra.com/api/v1/social \
  -H "Authorization: Bearer $EVERYINFRA_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"platform":"medium","action":"tag","params":{"tag":"programming"}}'
```

All capabilities use the same URL. Change `action` and `params` to call another one. Examples for `user_posts` and `publication` are in [examples/curl.sh](examples/curl.sh).

### Claude and Cursor (MCP)

The remote MCP URL is <https://api.everyinfra.com/mcp>. Add the `Authorization: Bearer` header with your API key. EveryInfra runs the server, so you install no local program.

Claude Code:

```bash
claude mcp add --transport http everyinfra https://api.everyinfra.com/mcp --header "Authorization: Bearer <API Key>"
```

Cursor and other clients that read `mcp.json` ([examples/mcp.json](examples/mcp.json)):

```json
{
  "mcpServers": {
    "everyinfra": {
      "url": "https://api.everyinfra.com/mcp",
      "headers": {
        "Authorization": "Bearer <API Key>"
      }
    }
  }
}
```

Custom connectors in Claude on the web and desktop, and ChatGPT, accept only a URL. Enter <https://api.everyinfra.com/mcp/all>, sign in to EveryInfra when asked, and allow access. You do not need to enter a key. Full steps: <https://everyinfra.com/en/mcp-server?utm_source=github&utm_medium=example_repo&utm_campaign=medium-api&utm_content=en_mcp>

### Price

| `action` | Per 1,000 calls |
|---|---|
| `tag` | $1.39 |
| `user_posts` | $1.39 |
| `publication` | $1.39 |

- Billing is per call, about $0.0014 each. Failed calls, empty results, parameter errors, and authentication failures are not charged.
- A new account gets a $1 trial allowance, valid for 24 hours. No credit card is needed. How to claim it: <https://everyinfra.com/en/pricing?utm_source=github&utm_medium=example_repo&utm_campaign=medium-api&utm_content=en_pricing>

### Fields

These are the fields that the 3 capabilities returned in our test. Each meaning is the first sentence of the field's entry in the API documentation. The link under each table has the full text.

#### `tag` (tag)

| Field | Meaning |
|---|---|
| `id` | The record's unique ID on the platform. |
| `url` | Link to the record on the platform. |
| `title` | Title. null when the platform has no titles (for example text-only posts). |
| `text` | Body text with HTML removed, returned in full and never cut short (on a few platforms the list results themselves carry only an excerpt; the platform's field notes say so). |
| `author_name` | Author's display name. |
| `author_url` | Link to the author's profile on the platform. |
| `is_members_only` | Whether the article is for members only. |
| `posted_at` | Publish time in ISO 8601, UTC (for example 2026-08-07T12:34:56+00:00). |
| `image_url` | Image link. |
| `platform` | Source platform identifier, the same as platform in the request (for example xiaohongshu, tiktok). |
| `tags` | Array of tags. |

In this test `author_url` was empty. Not every record has a value for it.

All parameters and fields: <https://everyinfra.com/en/medium-api/tag?utm_source=github&utm_medium=example_repo&utm_campaign=medium-api&utm_content=en_fields_tag>

#### `user_posts` (user content)

| Field | Meaning |
|---|---|
| `id` | The record's unique ID on the platform. |
| `url` | Link to the record on the platform. |
| `title` | Title. null when the platform has no titles (for example text-only posts). |
| `text` | Body text with HTML removed, returned in full and never cut short (on a few platforms the list results themselves carry only an excerpt; the platform's field notes say so). |
| `author_name` | Author's display name. |
| `author_url` | Link to the author's profile on the platform. |
| `is_members_only` | Whether the article is for members only. |
| `posted_at` | Publish time in ISO 8601, UTC (for example 2026-08-07T12:34:56+00:00). |
| `image_url` | Image link. |
| `platform` | Source platform identifier, the same as platform in the request (for example xiaohongshu, tiktok). |
| `tags` | Array of tags. |

In this test `author_url` was empty. Not every record has a value for it.

All parameters and fields: <https://everyinfra.com/en/medium-api/user_posts?utm_source=github&utm_medium=example_repo&utm_campaign=medium-api&utm_content=en_fields_user_posts>

#### `publication` (publication)

| Field | Meaning |
|---|---|
| `id` | The record's unique ID on the platform. |
| `url` | Link to the record on the platform. |
| `title` | Title. null when the platform has no titles (for example text-only posts). |
| `text` | Body text with HTML removed, returned in full and never cut short (on a few platforms the list results themselves carry only an excerpt; the platform's field notes say so). |
| `author_name` | Author's display name. |
| `author_url` | Link to the author's profile on the platform. |
| `is_members_only` | Whether the article is for members only. |
| `posted_at` | Publish time in ISO 8601, UTC (for example 2026-08-07T12:34:56+00:00). |
| `image_url` | Image link. |
| `platform` | Source platform identifier, the same as platform in the request (for example xiaohongshu, tiktok). |
| `tags` | Array of tags. |

In this test `author_url` was empty. Not every record has a value for it.

All parameters and fields: <https://everyinfra.com/en/medium-api/publication?utm_source=github&utm_medium=example_repo&utm_campaign=medium-api&utm_content=en_fields_publication>

### FAQ

**Do I need a Medium account or cookie to call the API?**

No. Send the `Authorization: Bearer` header with your API key. The request body holds `platform`, `action`, and the capability parameters. You do not scan a QR code, keep a login session, or open a browser.

**How much does it cost? Are failed calls charged? Is there a free allowance?**

Billing is per call, from $1.39 per 1,000 calls. Failed calls, empty results, parameter errors, and authentication failures are not charged. A new account gets a $1 trial allowance, valid for 24 hours. No credit card is needed. How to claim it: <https://everyinfra.com/en/pricing?utm_source=github&utm_medium=example_repo&utm_campaign=medium-api&utm_content=en_faq>

**Can I connect the Medium API to Claude or Cursor?**

Yes. The remote MCP URL is <https://api.everyinfra.com/mcp>. Add the `Authorization: Bearer` header with your API key. You install no local program. Setup for Claude, Cursor, ChatGPT, and Claude Code: <https://everyinfra.com/en/mcp-server?utm_source=github&utm_medium=example_repo&utm_campaign=medium-api&utm_content=en_faq>.

**What legal points apply when I use Medium data?**

The EveryInfra Terms of Service require you to make sure your use of the data follows applicable law and the terms of the relevant platform. Do not use the data for anything illegal or anything that violates privacy or intellectual property rights. Do not use bulk scraping for harassment, fraud, or other abuse. When you use personal information such as nicknames and avatars, keep only the fields your business needs.

**Which Medium data can I get?**

The EveryInfra Medium API has 3 capabilities:

- tag
- user content
- publication

Parameters and return fields for each capability are on the platform page: <https://everyinfra.com/en/medium-api?utm_source=github&utm_medium=example_repo&utm_campaign=medium-api&utm_content=en_faq>

### Tested

Before release, we ran the 3 commands in Quick start against the live API with this repo's code.

| Command | Time (Singapore, UTC+8) | Rows | Charged |
|---|---|---|---|
| `python main.py tag programming --out tag.csv` | 2026-11-29 19:10 | 9 | $0.001389 |
| `python main.py author medium --out author.csv` | 2026-11-29 19:11 | 10 | $0.001389 |
| `python main.py publication better-programming --out publication.csv` | 2026-11-29 19:11 | 10 | $0.001389 |

## 中文

本仓库用 Python 或 curl 读 Medium 公开数据：读某个标签下的文章、作者的文章列表和刊物的文章列表。只需一把 EveryInfra API Key，不用 Medium 账号和 Cookie，也能作为 MCP 工具接进 Claude、Cursor。按调用次数计费，这 3 个能力每千次 $1.39（每次约 $0.0014），失败和空结果不收费。Medium 共 3 个能力：<https://everyinfra.com/medium-api?utm_source=github&utm_medium=example_repo&utm_campaign=medium-api&utm_content=zh_intro>

### 快速开始

```bash
git clone https://github.com/everyinfra/medium-api.git
cd medium-api
pip install -r requirements.txt
export EVERYINFRA_API_KEY=<你的 API Key>
python main.py tag programming --out tag.csv
python main.py author medium --out author.csv
python main.py publication better-programming --out publication.csv
```

- `tag` 传标签短名（如 machine-learning），不是全文搜索；`author` 传作者 handle 或主页链接；`publication` 传刊物短名或刊物链接。
- 不加 `--out` 时打印前 3 条 JSON；加 `--out` 存成 .csv 或 .json。CSV 带 BOM，Excel 直接打开不乱码。
- API Key 在 everyinfra.com 注册后到控制台创建，步骤见 <https://everyinfra.com/docs?utm_source=github&utm_medium=example_repo&utm_campaign=medium-api&utm_content=zh_quickstart#quickstart>

### 用 curl 调

```bash
curl -X POST https://api.everyinfra.com/api/v1/social \
  -H "Authorization: Bearer $EVERYINFRA_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"platform":"medium","action":"tag","params":{"tag":"programming"}}'
```

所有能力都发到同一个地址，换 `action` 和 `params` 就行；`user_posts`、`publication` 的写法见 [examples/curl.sh](examples/curl.sh)。

### 接进 Claude、Cursor（MCP）

远程 MCP 地址是 <https://api.everyinfra.com/mcp>，请求头加 `Authorization: Bearer` 和 API Key；服务器由 EveryInfra 运行，不用装本地程序。

Claude Code：

```bash
claude mcp add --transport http everyinfra https://api.everyinfra.com/mcp --header "Authorization: Bearer <API Key>"
```

Cursor 等读 `mcp.json` 的客户端（[examples/mcp.json](examples/mcp.json)）：

```json
{
  "mcpServers": {
    "everyinfra": {
      "url": "https://api.everyinfra.com/mcp",
      "headers": {
        "Authorization": "Bearer <API Key>"
      }
    }
  }
}
```

Claude 网页版和桌面版的自定义连接器、ChatGPT 只能填网址：填 <https://api.everyinfra.com/mcp/all>，连接时登录 EveryInfra 并允许，不用填 Key。完整步骤见 <https://everyinfra.com/mcp-server?utm_source=github&utm_medium=example_repo&utm_campaign=medium-api&utm_content=zh_mcp>

### 价格

| 能力 | `action` | 每千次 |
|---|---|---|
| 标签内容 | `tag` | $1.39 |
| 用户内容 | `user_posts` | $1.39 |
| 出版物或专栏 | `publication` | $1.39 |

- 按调用次数计费，每次约 $0.0014；失败、空结果、参数错误和鉴权失败都不收费。
- 新账号有 $1 试用额度，24 小时内有效，不用信用卡，领取方式见 <https://everyinfra.com/pricing?utm_source=github&utm_medium=example_repo&utm_campaign=medium-api&utm_content=zh_pricing>

### 返回字段

下面是这 3 个能力实测返回的字段，含义取自接口文档每条说明的第一句，完整说明在每张表下面的链接里。

#### `tag`（标签内容）

| 字段 | 含义 |
|---|---|
| `id` | 该记录在原平台上的唯一标识。 |
| `url` | 该记录在原平台上的可访问链接。 |
| `title` | 标题。 |
| `text` | 正文内容，已去除 HTML 标签，全文返回、不截断（个别平台的列表结果本身只有摘要，以该平台的字段说明为准）。 |
| `author_name` | 作者昵称（显示名）。 |
| `author_url` | 作者在原平台的主页链接。 |
| `is_members_only` | 是否为会员专享文章。 |
| `posted_at` | 发布时间，ISO 8601 格式、UTC 时区（如 2026-08-07T12:34:56+00:00）。 |
| `image_url` | 图片链接。 |
| `platform` | 数据来源平台标识，与请求里的 platform 一致（如 xiaohongshu、tiktok）。 |
| `tags` | 标签数组。 |

这次实测里 `author_url` 是空的，不是每条记录都有。

完整参数和字段：<https://everyinfra.com/medium-api/tag?utm_source=github&utm_medium=example_repo&utm_campaign=medium-api&utm_content=zh_fields_tag>

#### `user_posts`（用户内容）

| 字段 | 含义 |
|---|---|
| `id` | 该记录在原平台上的唯一标识。 |
| `url` | 该记录在原平台上的可访问链接。 |
| `title` | 标题。 |
| `text` | 正文内容，已去除 HTML 标签，全文返回、不截断（个别平台的列表结果本身只有摘要，以该平台的字段说明为准）。 |
| `author_name` | 作者昵称（显示名）。 |
| `author_url` | 作者在原平台的主页链接。 |
| `is_members_only` | 是否为会员专享文章。 |
| `posted_at` | 发布时间，ISO 8601 格式、UTC 时区（如 2026-08-07T12:34:56+00:00）。 |
| `image_url` | 图片链接。 |
| `platform` | 数据来源平台标识，与请求里的 platform 一致（如 xiaohongshu、tiktok）。 |
| `tags` | 标签数组。 |

这次实测里 `author_url` 是空的，不是每条记录都有。

完整参数和字段：<https://everyinfra.com/medium-api/user_posts?utm_source=github&utm_medium=example_repo&utm_campaign=medium-api&utm_content=zh_fields_user_posts>

#### `publication`（出版物或专栏）

| 字段 | 含义 |
|---|---|
| `id` | 该记录在原平台上的唯一标识。 |
| `url` | 该记录在原平台上的可访问链接。 |
| `title` | 标题。 |
| `text` | 正文内容，已去除 HTML 标签，全文返回、不截断（个别平台的列表结果本身只有摘要，以该平台的字段说明为准）。 |
| `author_name` | 作者昵称（显示名）。 |
| `author_url` | 作者在原平台的主页链接。 |
| `is_members_only` | 是否为会员专享文章。 |
| `posted_at` | 发布时间，ISO 8601 格式、UTC 时区（如 2026-08-07T12:34:56+00:00）。 |
| `image_url` | 图片链接。 |
| `platform` | 数据来源平台标识，与请求里的 platform 一致（如 xiaohongshu、tiktok）。 |
| `tags` | 标签数组。 |

这次实测里 `author_url` 是空的，不是每条记录都有。

完整参数和字段：<https://everyinfra.com/medium-api/publication?utm_source=github&utm_medium=example_repo&utm_campaign=medium-api&utm_content=zh_fields_publication>

### 常见问题

**调用时要不要提供 Medium 账号或 Cookie？**

不用，请求头带 `Authorization: Bearer` 和 API Key 就能调，请求体写 `platform`、`action` 和能力参数。不用扫码、维护登录状态，也不用开浏览器。

**怎么收费？失败了收不收钱？有免费额度吗？**

按调用次数计费，每千次 $1.39 起。失败、空结果、参数错误和鉴权失败都不收费。新账号有 $1 试用额度，24 小时内有效，不用信用卡，领取方式见定价页 <https://everyinfra.com/pricing?utm_source=github&utm_medium=example_repo&utm_campaign=medium-api&utm_content=zh_faq>

**能把 Medium 接口接进 Claude、Cursor 吗？**

能，远程 MCP 地址是 <https://api.everyinfra.com/mcp>，请求头加 `Authorization: Bearer` 和 API Key，不用装本地程序。Claude、Cursor、ChatGPT、Claude Code 配置见 <https://everyinfra.com/mcp-server?utm_source=github&utm_medium=example_repo&utm_campaign=medium-api&utm_content=zh_faq>。

**用 Medium 数据要注意哪些合规问题？**

EveryInfra 服务条款要求你自行确保数据用法符合适用法律和相关平台条款，禁止用于违法、侵犯隐私或知识产权，或批量抓取用于骚扰、欺诈等恶意用途。用到昵称、头像等个人信息时，只留业务用得上的字段。

**可以拿到 Medium 的哪些数据？**

Medium 有 3 个能力：标签内容、用户内容、出版物或专栏。每个能力的参数和返回字段见平台页 <https://everyinfra.com/medium-api?utm_source=github&utm_medium=example_repo&utm_campaign=medium-api&utm_content=zh_faq>

### 实测记录

发布前用本仓的代码对线上接口跑过一遍，命令就是「快速开始」里的 3 条。

| 命令 | 时间（新加坡时间） | 返回条数 | 扣费 |
|---|---|---|---|
| `python main.py tag programming --out tag.csv` | 2026-11-29 19:10 | 9 | $0.001389 |
| `python main.py author medium --out author.csv` | 2026-11-29 19:11 | 10 | $0.001389 |
| `python main.py publication better-programming --out publication.csv` | 2026-11-29 19:11 | 10 | $0.001389 |

`tag` 返回的一条（正文截到 60 字，作者字段没放进来）：

```json
{
  "id": "8a4aeb29a293",
  "title": "LLM-Guided Program Search: FunSearch, AlphaEvolve, and the “AI Scientist”",
  "text": "Day 87 of an ongoing daily series on advanced machine learni…",
  "posted_at": "2026-11-29T00:00:00+00:00",
  "tags": "technology;programming;machine-learning;self-improvement;artificial-intelligence"
}
```

<!-- company-info -->
## Company

EveryInfra LLC · 30 N Gould St, Ste N, Sheridan, WY 82801, USA · +1 (307) 418-3419 · [everyinfra.com](https://everyinfra.com)
<!-- /company-info -->

## License

MIT
