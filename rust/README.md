# hitechcloud-sender (Rust)

Official Rust SDK for HiTechCloud Sender. Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-sender = "0.1"
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_sender::{Client, Options};

# async fn run() -> Result<(), hitechcloud_sender::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_SENDER_URL, HITECHCLOUD_SENDER_KEY
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
