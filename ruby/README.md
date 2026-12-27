# hitechcloud-sender (Ruby)

Official Ruby SDK for HiTechCloud Sender. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-sender", git: "https://github.com/hitechcloudvn/hitechcloud-sender-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/sender"

client = HiTechCloudSender::Client.new # reads HITECHCLOUD_SENDER_URL, HITECHCLOUD_SENDER_KEY
```

Errors inherit from `HiTechCloudSender::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
