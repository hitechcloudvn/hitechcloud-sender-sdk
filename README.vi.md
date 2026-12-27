> [English](README.md) | **Tiếng Việt**

# SDK HiTechCloud Sender

[![CI](https://github.com/hitechcloudvn/hitechcloud-sender-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-sender-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

API gửi thư giao dịch và marketing (gửi, thống kê, tên miền, danh sách chặn, webhook, mẫu thư, list/liên hệ/chiến dịch, định tuyến thư đến). Chỉ gửi tới người nhận đã đồng ý (Nghị định 91/2020/NĐ-CP).

Bộ SDK chính thức cho **HiTechCloud Sender** bằng 11 ngôn ngữ: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust, Kotlin, Swift, Dart. Gồm 44 endpoint trong 11 nhóm, sinh từ cùng một manifest nên mọi ngôn ngữ hoạt động giống nhau.

| | |
|---|---|
| URL gốc của API | `https://api-sender.hitechcloud.vn/v1` |
| Xác thực | `Authorization: Bearer sender_<key_id>.<secret>` |
| Cổng quản lý (tạo khoá, cấu hình) | <https://portal-sender.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/tai-lieu/email-relay> |
| Sản phẩm | [/email-relay](https://hitechcloud.vn/email-relay) |
| Package Laravel | [hitechcloudvn/hitechcloud-sender-laravel](https://github.com/hitechcloudvn/hitechcloud-sender-laravel) |

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_SENDER_URL` | URL gốc (mặc định `https://api-sender.hitechcloud.vn/v1`) |
| `HITECHCLOUD_SENDER_KEY` | Khoá API (sender_<key_id>.<secret>) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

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

Ví dụ nhanh cho từng ngôn ngữ có trong [README.md](README.md#quick-start) và thư mục `examples/` của mỗi ngôn ngữ.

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
| `marketing` | POST | `/campaigns/{id}/schedule` | Lên lịch (hoặc gửi ngay) chiến dịch — gửi thư thật tới list. **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `marketing` | POST | `/campaigns/{id}/cancel` | Huỷ chiến dịch nháp/đã lên lịch/đang gửi. |
| `marketing` | POST | `/campaigns/{id}/test` | Gửi thử chiến dịch tới 1..5 địa chỉ. |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Webhook

HiTechCloud Sender ký mỗi lần gửi trong header `X-HiTechCloud-Signature` (timestamp ở `X-HiTechCloud-Timestamp`). Hãy xác minh trên **thân thô** trước khi parse; mọi SDK có hàm `verifyWebhook` / `verify_webhook` / `VerifyWebhook` và hàm trả boolean (so sánh thời gian hằng, dung sai timestamp 300 giây).

Sự kiện: `email.accepted`, `email.delivered`, `email.deferred`, `email.bounced`, `email.complained`, `email.suppressed`, `email.opened`, `email.clicked`, `email.unsubscribed`, `email.failed`, `inbound.received`, `webhook.test`.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng.

## Giới hạn

1.200 yêu cầu API/phút/tài khoản (429 rate_limited). Hạn mức gửi theo gói (mặc định 60/phút, 1.000/giờ, 2.000/ngày, 20.000/tháng; vượt phút/giờ 429, ngày/tháng 403 quota_exceeded). Tối đa 20 khoá API, 10 webhook, 50 người nhận mỗi lần gửi (mặc định).

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)
