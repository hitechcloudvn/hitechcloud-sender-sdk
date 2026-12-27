"""Example: credentials come from HITECHCLOUD_SENDER_KEY."""

from hitechcloud_sender import ApiError, Sender


def main() -> None:
    client = Sender()
    try:
        print(client.messages.list_messages())
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()
