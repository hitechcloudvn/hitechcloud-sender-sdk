//! Example: credentials come from `HITECHCLOUD_SENDER_KEY`.
//! Run with `cargo run --example basic`.

use hitechcloud_sender::{Client, Options};

#[tokio::main(flavor = "current_thread")]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let client = Client::new(Options::default())?;
    let result = client.messages().list_messages(Default::default()).await?;
    println!("{result}");
    Ok(())
}
