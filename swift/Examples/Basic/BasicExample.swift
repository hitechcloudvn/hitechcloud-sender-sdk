// Example: credentials come from HITECHCLOUD_SENDER_KEY.
// Run: swift run HiTechCloudSenderExample
import Foundation
import HiTechCloudSender

@main
struct BasicExample {
    static func main() async {
        do {
            let client = try Sender()
            let result = try await client.messages.listMessages()
            print(result)
        } catch let error as APIError {
            print("HTTP \(error.status) \(error.code ?? ""): \(error.message)")
        } catch {
            print(error)
        }
    }
}
