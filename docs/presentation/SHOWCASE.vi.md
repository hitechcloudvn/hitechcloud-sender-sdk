<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud Sender"></p>

# Showcase: SDK HiTechCloud Sender

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Thư giao dịch, mẫu thư, chiến dịch và sự kiện gửi nhận từ 11 ngôn ngữ.

Tải về: [PowerPoint](hitechcloud-sender-sdk-vi.pptx) · [PDF](hitechcloud-sender-sdk-vi.pdf)

## Biết thư đã đi tới đâu

| Trước đây | Với dự án này |
| --- | --- |
| SMTP báo đã nhận rồi im lặng | Sự kiện và webhook báo đã tới, bị trả lại hay bị khiếu nại |
| Địa chỉ hỏng vẫn bị gửi đi gửi lại | Danh sách chặn giữ lại các địa chỉ không được gửi |
| Nhóm di động và nhóm máy chủ hiểu API mỗi bên một kiểu | Client Kotlin, Swift, Dart theo cùng quy tắc với client phía máy chủ |
| Xử lý lỗi bằng cách so mã trạng thái từng chỗ | Lỗi có kiểu riêng: xác thực, không tìm thấy, vượt giới hạn và các loại khác |

## Không chỉ là lệnh gửi

<img src="images/features-vi.png" alt="Gửi có chống trùng; Mẫu thư; Danh sách và chiến dịch; Thư đến; 11 client sinh tự động; Thử lại có kiểm soát">

## Gửi lá thư đầu tiên

<img src="images/flow-vi.png" alt="Thêm tên miền → Xác minh → Gửi → Theo dõi">

## Một manifest, mười một client

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 44 endpoint |
| Nhóm endpoint: 11 | send, messages, events, stats, domains và các nhóm khác |
| Hàm kiểm chữ ký webhook | Kiểm chữ ký webhook trên thân thô, có ở mọi ngôn ngữ |
| hitechcloud-sender-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Từ cài đặt đến yêu cầu đầu tiên

1. Tạo khoá API tại portal-sender.hitechcloud.vn
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Đặt các biến môi trường như bên dưới
4. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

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

## Giới hạn và trách nhiệm

- **Phải có đồng ý.** Không được gửi quảng cáo khi chưa có đồng ý; không nhập danh sách mua
- **Chiến dịch gửi rồi không thu lại.** scheduleCampaign được đánh dấu nguy hiểm: hãy gửi thử trước
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-sender-sdk-vi.pdf)
