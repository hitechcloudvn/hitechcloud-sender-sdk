<p align="center"><img src="docs/presentation/images/banner-en.png" alt="HiTechCloud Sender SDK: Transactional mail, templates, campaigns and delivery events from 11 languages"></p>

# HiTechCloud Sender SDK

**English** · [Tiếng Việt](README.vi.md)

Client libraries for HiTechCloud Sender, a mail API for receipts, password resets and opt-in campaigns. For developers who want delivery results, not just an SMTP connection. You need an API key and a verified sending domain. Mail may only go to people who agreed to receive it (Decree 91/2020/ND-CP).

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/hitechcloud-sender-sdk-en.pptx), [PDF](docs/presentation/hitechcloud-sender-sdk-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="More than a send call: Send with a key; Templates; Lists and campaigns; Inbound mail; 11 generated clients; Careful retries"></p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Add the domain → Verify → Send → Follow"></p>

## At a glance

[![CI](https://github.com/hitechcloudvn/hitechcloud-sender-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-sender-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Item | Value |
| --- | --- |
| API base URL | `https://api-sender.hitechcloud.vn/v1` |
| Authentication | Bearer token: `sender_<key_id>.<secret>` |
| Portal (keys, settings) | <https://portal-sender.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/tai-lieu/email-relay> |
| Products | [/email-relay](https://hitechcloud.vn/email-relay) |
| Laravel package | [hitechcloudvn/hitechcloud-sender-laravel](https://github.com/hitechcloudvn/hitechcloud-sender-laravel) |

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-sender-sdk/releases); PHP packages are on Packagist, Rust crates on crates.io, Kotlin artifacts on GitHub Packages, and the Swift package is used straight from the git tag; publishing to npm, PyPI, Maven Central, NuGet, RubyGems and pub.dev is prepared and switches on once those registry accounts are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-sender-sdk/releases/download/v0.2.0/hitechcloud-sender-0.2.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-sender @ git+https://github.com/hitechcloudvn/hitechcloud-sender-sdk@v0.2.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-sender-sdk/go@v0.2.0` |
| PHP 8.1+ | `composer require hitechcloud/sender-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/sender-sdk)) |
| Java 17+ | download `hitechcloud-sender-0.2.0.jar` from the release (Maven `vn.hitechcloud:hitechcloud-sender:0.2.0` once published) |
| C# / .NET 8 | download `HiTechCloud.Sender.0.2.0.nupkg` from the release (`dotnet add package HiTechCloud.Sender` once published) |
| Ruby 3.1+ | `gem "hitechcloud-sender", git: "https://github.com/hitechcloudvn/hitechcloud-sender-sdk", tag: "v0.2.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-sender` ([crates.io](https://crates.io/crates/hitechcloud-sender)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-sender-kotlin:0.2.0")` from GitHub Packages ([setup](kotlin/README.md#install); Maven Central once published) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-sender-sdk.git", from: "0.2.0")`, product `HiTechCloudSender` |
| Dart 3.3+ / Flutter | `hitechcloud_sender: {git: {url: https://github.com/hitechcloudvn/hitechcloud-sender-sdk.git, path: dart, ref: v0.2.0}}` (`dart pub add hitechcloud_sender` once on pub.dev) |

## Quick start

**TypeScript**

```ts
import { Sender } from "hitechcloud-sender";

const client = new Sender({ apiKey: process.env.HITECHCLOUD_SENDER_KEY });
const result = await client.messages.listMessages();
```

**Python**

```python
from hitechcloud_sender import Sender

client = Sender()  # reads HITECHCLOUD_SENDER_* from the environment
result = client.messages.list_messages()
```

**Go**

```go
client, err := sender.NewClient(sender.Options{}) // reads HITECHCLOUD_SENDER_*
result, err := client.Messages.ListMessages(ctx, nil)
```

**Kotlin**

```kotlin
val client = Sender() // reads HITECHCLOUD_SENDER_*
val result = client.messages.listMessages() // suspend
```

**Swift**

```swift
let client = try Sender() // reads HITECHCLOUD_SENDER_*
let result = try await client.messages.listMessages()
```

**Dart / Flutter**

```dart
final client = Sender(); // reads HITECHCLOUD_SENDER_*
final result = await client.messages.listMessages();
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) has its own README, an example and tests.

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_SENDER_URL` | Base URL (default `https://api-sender.hitechcloud.vn/v1`) |
| `HITECHCLOUD_SENDER_KEY` | API key: `sender_<key_id>.<secret>` |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> Create keys in the portal with the scopes `send`, `read` and `manage` (all three by default). A missing scope returns `403`. API keys, SMTP credentials, tracking settings and the audit log are managed in the portal only and are not part of this SDK. A suspended account can only read; a closed account gets `403` for every call.

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `send` | POST | `/send` | Send a transactional email to 1..max_recipients recipients (one message per recipient). Optional Idempotency-Key header (max 100 chars) replays the earlier result. |
| `send` | POST | `/emails` | Alias of POST /send (same handler). |
| `messages` | GET | `/messages` | List sent messages (newest first, cursor pagination). |
| `messages` | GET | `/messages/{id}` | Get one message with its event timeline. |
| `events` | GET | `/events` | List delivery events (newest first). |
| `stats` | GET | `/stats` | Daily aggregated statistics (default last 30 days), split by stream and sending domain. |
| `domains` | GET | `/domains` | List sending/inbound domains with required DNS records. |
| `domains` | POST | `/domains` | Add a domain (returns DNS records to publish). |
| `domains` | GET | `/domains/{id}` | Get a domain and its verification state. |
| `domains` | PATCH | `/domains/{id}` | Enable/disable inbound mail on a domain. |
| `domains` | DELETE | `/domains/{id}` | Remove a domain. |
| `domains` | POST | `/domains/{id}/verify` | Re-check DNS now (ownership, DKIM, SPF, DMARC, Return-Path, MX). |
| `suppressions` | GET | `/suppressions` | List suppressed addresses. |
| `suppressions` | POST | `/suppressions` | Add an address to the suppression list. |
| `suppressions` | DELETE | `/suppressions/{email}` | Remove an address from the suppression list (complaints cannot be removed). |
| `webhooks` | GET | `/webhooks` | List webhooks with delivery counters. |
| `webhooks` | POST | `/webhooks` | Create a webhook (max 10). The signing secret (whsec_…) is returned only once. |
| `webhooks` | DELETE | `/webhooks/{id}` | Remove a webhook (pending deliveries are failed). |
| `webhooks` | POST | `/webhooks/{id}/test` | Send a signed webhook.test event now and return the HTTP result. |
| `webhooks` | GET | `/webhooks/{id}/deliveries` | Delivery history of a webhook. |
| `templates` | GET | `/templates` | List templates. |
| `templates` | POST | `/templates` | Create a template. |
| `templates` | PUT | `/templates/{id}` | Create or replace a template with the given id. |
| `templates` | DELETE | `/templates/{id}` | Delete a template. |
| `inbound` | GET | `/routes` | List inbound routing rules. |
| `inbound` | POST | `/routes` | Create an inbound route for a verified inbound domain. |
| `inbound` | DELETE | `/routes/{id}` | Delete an inbound route. |
| `inbound` | GET | `/inbound` | List received inbound messages (metadata). |
| `inbound` | GET | `/inbound/{id}/raw` | Download the raw RFC 822 message (kept 30 days, 410 after). |
| `account` | GET | `/account` | Account details, plan limits, current usage, SMTP settings. |
| `marketing` | GET | `/lists` | List marketing lists. |
| `marketing` | POST | `/lists` | Create a marketing list (from_email domain must be verified). |
| `marketing` | GET | `/contacts` | List contacts. |
| `marketing` | POST | `/contacts` | Add or update a contact in a list with consent evidence (double opt-in unless consent_confirmed). |
| `marketing` | POST | `/contacts/import` | Import contacts from CSV (header row with an email column, ≤8 MB). |
| `marketing` | DELETE | `/contacts/{id}` | Delete a contact. |
| `marketing` | GET | `/contacts/{id}/consent` | Consent history of a contact. |
| `marketing` | GET | `/campaigns` | List campaigns. |
| `marketing` | POST | `/campaigns` | Create a campaign draft. |
| `marketing` | GET | `/campaigns/{id}` | Get a campaign. |
| `marketing` | PUT | `/campaigns/{id}` | Create or replace a campaign with the given id. |
| `marketing` | POST | `/campaigns/{id}/schedule` | Schedule (or send now) a campaign: sends real email to the list. **(real, billable or irreversible)** |
| `marketing` | POST | `/campaigns/{id}/cancel` | Cancel a draft/scheduled/sending campaign. |
| `marketing` | POST | `/campaigns/{id}/test` | Send test copies of a campaign to 1..5 addresses. |

Call any other path with the generic `request` method of each client.

## Webhooks

HiTechCloud Sender signs every delivery in `X-HiTechCloud-Signature` (timestamp in `X-HiTechCloud-Timestamp`). Verify the **raw** request body before parsing it; every SDK exposes `verifyWebhook` / `verify_webhook` / `VerifyWebhook` and a boolean helper (constant-time comparison, timestamp tolerance 300 s).

Events: `email.accepted`, `email.delivered`, `email.deferred`, `email.bounced`, `email.complained`, `email.suppressed`, `email.opened`, `email.clicked`, `email.unsubscribed`, `email.failed`, `inbound.received`, `webhook.test`.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"error":{"code":"<code>","message":"<text>"}}`.

## Limits

1,200 API requests/min per account (429 rate_limited). Sending quota per plan (default 60/min, 1,000/h, 2,000/day, 20,000/month; 429 per-minute/hour, 403 day/month quota_exceeded). Max 20 API keys, 10 webhooks, 50 recipients per send by default.

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md) · [Changelog](CHANGELOG.md)
