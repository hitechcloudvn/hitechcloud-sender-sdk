// Example: credentials come from HITECHCLOUD_SENDER_KEY.
// Run: dart run example/example.dart
import 'package:hitechcloud_sender/hitechcloud_sender.dart';

Future<void> main() async {
  final client = Sender();
  try {
    final result = await client.messages.listMessages();
    print(result);
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code ?? ''}: ${e.message}');
  } finally {
    client.close();
  }
}
