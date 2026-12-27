// Example (not a test): credentials come from HITECHCLOUD_SENDER_KEY.
package vn.hitechcloud.sender;

final class Example {
    private Example() {}

    public static void main(String[] args) {
        SenderClient client = SenderClient.fromEnvironment();
        try {
            System.out.println(client.messages().listMessages());
        } catch (ApiException e) {
            System.err.println("HTTP " + e.getStatus() + " " + e.getCode() + ": " + e.getMessage());
        }
    }
}
