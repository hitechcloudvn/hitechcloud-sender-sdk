# HiTechCloud Sender — Java SDK

Maven coordinates: `vn.hitechcloud:hitechcloud-sender:0.1.0` (Java 17+).

```java
SenderClient client = ClientOptions.builder()
    .apiKey(System.getenv("HITECHCLOUD_SENDER_KEY"))
    .build();
```

Build and test: `mvn -B test`. See the repository [README](../README.md) for the full guide.
