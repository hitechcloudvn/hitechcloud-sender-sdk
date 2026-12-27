// Example (not a test): credentials come from HITECHCLOUD_SENDER_KEY.
using System;
using System.Threading.Tasks;
using HiTechCloud.Sender;

namespace HiTechCloud.Sender.Tests
{
    internal static class Example
    {
        public static async Task RunAsync()
        {
            var client = new SenderClient();
            try
            {
                Console.WriteLine(await client.Messages.ListMessagesAsync());
            }
            catch (ApiException e)
            {
                Console.Error.WriteLine($"HTTP {e.Status} {e.Code}: {e.Message}");
            }
        }
    }
}
