<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="SDK HiTechCloud Sender: Thư giao dịch, mẫu thư, chiến dịch và sự kiện gửi nhận từ 11 ngôn ngữ"></p>

# SDK HiTechCloud Sender

[English](README.md) · **Tiếng Việt**

Bộ thư viện gọi HiTechCloud Sender, API gửi biên nhận, thư đặt lại mật khẩu và chiến dịch tới người đã đồng ý. Dành cho lập trình viên cần biết kết quả gửi, không chỉ một kết nối SMTP. Bạn cần khoá API và tên miền gửi đã xác minh. Chỉ gửi cho người đã đồng ý nhận (Nghị định 91/2020/NĐ-CP).

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/hitechcloud-sender-sdk-vi.pptx), [PDF](docs/presentation/hitechcloud-sender-sdk-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="Không chỉ là lệnh gửi: Gửi có chống trùng; Mẫu thư; Danh sách và chiến dịch; Thư đến; 11 client sinh tự động; Thử lại có kiểm soát"></p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Thêm tên miền → Xác minh → Gửi → Theo dõi"></p>

## Thông tin nhanh

[![CI](https://github.com/hitechcloudvn/hitechcloud-sender-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-sender-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Mục | Giá trị |
| --- | --- |
| URL gốc của API | `https://api-sender.hitechcloud.vn/v1` |
| Xác thực | Bearer token: `sender_<key_id>.<secret>` |
| Cổng quản lý (tạo khoá, cấu hình) | <https://portal-sender.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/tai-lieu/email-relay> |
| Sản phẩm | [/email-relay](https://hitechcloud.vn/email-relay) |
| Package Laravel | [hitechcloudvn/hitechcloud-sender-laravel](https://github.com/hitechcloudvn/hitechcloud-sender-laravel) |

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-sender-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-sender-sdk/releases/download/v0.2.0/hitechcloud-sender-0.2.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-sender @ git+https://github.com/hitechcloudvn/hitechcloud-sender-sdk@v0.2.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-sender-sdk/go@v0.2.0` |
| PHP 8.1+ | `composer require hitechcloud/sender-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/sender-sdk)) |
| Java 17+ | tải `hitechcloud-sender-0.2.0.jar` trong release (Maven `vn.hitechcloud:hitechcloud-sender:0.2.0` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.Sender.0.2.0.nupkg` trong release (`dotnet add package HiTechCloud.Sender` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-sender", git: "https://github.com/hitechcloudvn/hitechcloud-sender-sdk", tag: "v0.2.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-sender` ([crates.io](https://crates.io/crates/hitechcloud-sender)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-sender-kotlin:0.2.0")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-sender-sdk.git", from: "0.2.0")`, product `HiTechCloudSender` |
| Dart 3.3+ / Flutter | `hitechcloud_sender: {git: {url: https://github.com/hitechcloudvn/hitechcloud-sender-sdk.git, path: dart, ref: v0.2.0}}` (`dart pub add hitechcloud_sender` khi đã lên pub.dev) |

## Bắt đầu nhanh

**TypeScript**

```ts
import { Sender } from "hitechcloud-sender";

const client = new Sender({ apiKey: process.env.HITECHCLOUD_SENDER_KEY });
const result = await client.messages.listMessages();
```

**Python**

```python
from hitechcloud_sender import Sender

client = Sender()  # đọc HITECHCLOUD_SENDER_* từ biến môi trường
result = client.messages.list_messages()
```

**Go**

```go
client, err := sender.NewClient(sender.Options{}) // đọc HITECHCLOUD_SENDER_*
result, err := client.Messages.ListMessages(ctx, nil)
```

**Kotlin**

```kotlin
val client = Sender() // đọc HITECHCLOUD_SENDER_*
val result = client.messages.listMessages() // suspend
```

**Swift**

```swift
let client = try Sender() // đọc HITECHCLOUD_SENDER_*
let result = try await client.messages.listMessages()
```

**Dart / Flutter**

```dart
final client = Sender(); // đọc HITECHCLOUD_SENDER_*
final result = await client.messages.listMessages();
```

Mỗi thư mục ngôn ngữ ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) có README riêng, một ví dụ và bộ kiểm thử.

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_SENDER_URL` | URL gốc (mặc định `https://api-sender.hitechcloud.vn/v1`) |
| `HITECHCLOUD_SENDER_KEY` | Khoá API: `sender_<key_id>.<secret>` |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

> Tạo khoá trong cổng với quyền `send`, `read`, `manage` (mặc định đủ ba). Thiếu quyền trả `403`. Khoá API, thông tin SMTP, cấu hình theo dõi và nhật ký tài khoản chỉ quản lý trong cổng, không có trong SDK. Tài khoản bị tạm ngưng chỉ đọc được; tài khoản đã đóng nhận `403` với mọi lời gọi.

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `send` | POST | `/send` | Gửi thư giao dịch tới 1..max_recipients người nhận (mỗi người một thư). Header Idempotency-Key (tuỳ chọn, ≤100 ký tự) trả lại kết quả cũ nếu gửi trùng. |
| `send` | POST | `/emails` | Bí danh của POST /send (cùng handler). |
| `messages` | GET | `/messages` | Danh sách thư đã gửi (mới nhất trước, phân trang con trỏ). |
| `messages` | GET | `/messages/{id}` | Chi tiết một thư kèm dòng sự kiện. |
| `events` | GET | `/events` | Danh sách sự kiện giao nhận (mới nhất trước). |
| `stats` | GET | `/stats` | Thống kê theo ngày (mặc định 30 ngày), tách theo stream và tên miền gửi. |
| `domains` | GET | `/domains` | Danh sách tên miền gửi/nhận kèm bản ghi DNS cần tạo. |
| `domains` | POST | `/domains` | Thêm tên miền (trả bản ghi DNS cần tạo). |
| `domains` | GET | `/domains/{id}` | Chi tiết tên miền và trạng thái xác minh. |
| `domains` | PATCH | `/domains/{id}` | Bật/tắt nhận thư đến cho tên miền. |
| `domains` | DELETE | `/domains/{id}` | Gỡ tên miền. |
| `domains` | POST | `/domains/{id}/verify` | Kiểm tra DNS ngay (sở hữu, DKIM, SPF, DMARC, Return-Path, MX). |
| `suppressions` | GET | `/suppressions` | Danh sách địa chỉ bị chặn gửi. |
| `suppressions` | POST | `/suppressions` | Thêm địa chỉ vào danh sách chặn. |
| `suppressions` | DELETE | `/suppressions/{email}` | Gỡ địa chỉ khỏi danh sách chặn (không gỡ được khiếu nại). |
| `webhooks` | GET | `/webhooks` | Danh sách webhook kèm số lần giao. |
| `webhooks` | POST | `/webhooks` | Tạo webhook (tối đa 10). Bí mật ký (whsec_…) chỉ trả về một lần. |
| `webhooks` | DELETE | `/webhooks/{id}` | Gỡ webhook (lượt giao đang chờ bị huỷ). |
| `webhooks` | POST | `/webhooks/{id}/test` | Gửi ngay sự kiện webhook.test có ký và trả kết quả HTTP. |
| `webhooks` | GET | `/webhooks/{id}/deliveries` | Lịch sử giao của một webhook. |
| `templates` | GET | `/templates` | Danh sách mẫu thư. |
| `templates` | POST | `/templates` | Tạo mẫu thư. |
| `templates` | PUT | `/templates/{id}` | Tạo hoặc thay mẫu thư theo id. |
| `templates` | DELETE | `/templates/{id}` | Xoá mẫu thư. |
| `inbound` | GET | `/routes` | Danh sách quy tắc định tuyến thư đến. |
| `inbound` | POST | `/routes` | Tạo quy tắc thư đến cho tên miền nhận đã xác minh. |
| `inbound` | DELETE | `/routes/{id}` | Xoá quy tắc thư đến. |
| `inbound` | GET | `/inbound` | Danh sách thư đến đã nhận (siêu dữ liệu). |
| `inbound` | GET | `/inbound/{id}/raw` | Tải thư gốc RFC 822 (giữ 30 ngày, sau đó 410). |
| `account` | GET | `/account` | Thông tin tài khoản, hạn mức gói, mức dùng hiện tại, thông số SMTP. |
| `marketing` | GET | `/lists` | Danh sách list marketing. |
| `marketing` | POST | `/lists` | Tạo list marketing (tên miền from_email phải đã xác minh). |
| `marketing` | GET | `/contacts` | Danh sách liên hệ. |
| `marketing` | POST | `/contacts` | Thêm/cập nhật liên hệ vào list kèm bằng chứng đồng ý (double opt-in trừ khi consent_confirmed). |
| `marketing` | POST | `/contacts/import` | Nhập liên hệ từ CSV (có dòng tiêu đề, cột email, ≤8 MB). |
| `marketing` | DELETE | `/contacts/{id}` | Xoá liên hệ. |
| `marketing` | GET | `/contacts/{id}/consent` | Lịch sử đồng ý của liên hệ. |
| `marketing` | GET | `/campaigns` | Danh sách chiến dịch. |
| `marketing` | POST | `/campaigns` | Tạo nháp chiến dịch. |
| `marketing` | GET | `/campaigns/{id}` | Chi tiết chiến dịch. |
| `marketing` | PUT | `/campaigns/{id}` | Tạo hoặc thay chiến dịch theo id. |
| `marketing` | POST | `/campaigns/{id}/schedule` | Lên lịch (hoặc gửi ngay) chiến dịch: gửi thư thật tới list. **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `marketing` | POST | `/campaigns/{id}/cancel` | Huỷ chiến dịch nháp/đã lên lịch/đang gửi. |
| `marketing` | POST | `/campaigns/{id}/test` | Gửi thử chiến dịch tới 1..5 địa chỉ. |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Webhook

HiTechCloud Sender ký mỗi lần gửi trong header `X-HiTechCloud-Signature` (timestamp ở `X-HiTechCloud-Timestamp`). Hãy xác minh trên **thân thô** trước khi parse; mọi SDK có hàm `verifyWebhook` / `verify_webhook` / `VerifyWebhook` và hàm trả boolean (so sánh thời gian hằng, dung sai timestamp 300 giây).

Sự kiện: `email.accepted`, `email.delivered`, `email.deferred`, `email.bounced`, `email.complained`, `email.suppressed`, `email.opened`, `email.clicked`, `email.unsubscribed`, `email.failed`, `inbound.received`, `webhook.test`.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng. Dịch vụ trả lỗi ở dạng `{"error":{"code":"<code>","message":"<text>"}}`.

## Giới hạn

1.200 yêu cầu API/phút/tài khoản (429 rate_limited). Hạn mức gửi theo gói (mặc định 60/phút, 1.000/giờ, 2.000/ngày, 20.000/tháng; vượt phút/giờ 429, ngày/tháng 403 quota_exceeded). Tối đa 20 khoá API, 10 webhook, 50 người nhận mỗi lần gửi (mặc định).

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md) · [Nhật ký thay đổi](CHANGELOG.md)
