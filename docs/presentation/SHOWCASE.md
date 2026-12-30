<p align="center"><img src="images/banner-en.png" alt="HiTechCloud Sender SDK"></p>

# HiTechCloud Sender SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Transactional mail, templates, campaigns and delivery events from 11 languages.

Download: [PowerPoint](hitechcloud-sender-sdk-en.pptx) · [PDF](hitechcloud-sender-sdk-en.pdf)

## Know what happened to a message

| Before | With this project |
| --- | --- |
| SMTP says accepted and then there is silence | Events and webhooks report delivery, bounce and complaint |
| Old addresses are mailed again and again | The suppression list blocks addresses that must not get mail |
| The mobile team and the server team read the API differently | Kotlin, Swift and Dart clients follow the same rules as the server ones |
| Error handling means comparing status codes by hand | Errors arrive as types: authentication, not found, rate limit and more |

## More than a send call

<img src="images/features-en.png" alt="Send with a key; Templates; Lists and campaigns; Inbound mail; 11 generated clients; Careful retries">

## Sending the first message

<img src="images/flow-en.png" alt="Add the domain → Verify → Send → Follow">

## One manifest, eleven clients

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 44 endpoints |
| Endpoint groups: 11 | send, messages, events, stats, domains and more |
| Webhook helpers | Verify the signature of a delivery on the raw body, in every language |
| hitechcloud-sender-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## From install to first request

1. Create an API key at portal-sender.hitechcloud.vn
2. Install the package for your language, see the Install table
3. Set the environment variables shown below
4. Run the example in the examples folder of your language

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/sender-sdk
cargo add hitechcloud-sender

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-sender-sdk
pip install "git+https://$REPO@v0.2.0#subdirectory=python"
go get $REPO/go@v0.2.0

export HITECHCLOUD_SENDER_KEY=...
```

## Limits and duties

- **Consent is required.** Marketing mail without consent is not allowed; bought lists must not be imported
- **Campaigns are irreversible once sent.** scheduleCampaign is marked as dangerous: send a test first
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-sender-sdk-en.pdf)
