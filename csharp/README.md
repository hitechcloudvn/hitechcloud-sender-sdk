# HiTechCloud Sender — .NET SDK

NuGet package: `HiTechCloud.Sender` (.NET 8).

```csharp
using HiTechCloud.Sender;

var client = new SenderClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_SENDER_KEY") });
```

Build and test: `dotnet test tests/HiTechCloud.Sender.Tests`. See the repository [README](../README.md) for the full guide.
