import 'package:beatask_flutter/core/services/http/base_http.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:connectivity_plus/connectivity_plus.dart';
class NotificationsDatasource {
  late IO.Socket socket;
  final BaseHttp _baseHttp;

  NotificationsDatasource(this._baseHttp) {
    socket = IO.io(
      " https://cdb1-2407-d000-f-a6a8-f8e6-6a49-501d-c429.ngrok-free.app",
      <String, dynamic>{
        "transports": ["websocket"],
        "autoConnect": false,
      },
    );
  }

  void connect({
    required String userId,
    required Function(Map<String, dynamic>) onNotification,
  }) {
    socket.io.options?['query'] = {'userId': userId};

    socket.connect();

    socket.onConnect((_) {
      print('✅ Connected to Notification Socket');
    });

    socket.on('notification', (data) {
      print('📥 Notification received: $data');
      if (data is Map) {
        onNotification(Map<String, dynamic>.from(data));
      }
    });

    socket.onDisconnect((_) {
      print('🔌 Disconnected from Notification Socket');
    });

    socket.onConnectError((err) {
      print('❌ Notification Socket Connection Error: $err');
    });

    socket.onError((err) {
      print('❌ Notification Socket Error: $err');
    });
  }

  void disconnect() {
    socket.disconnect();
    print('🔕 Notification Socket Disconnected');
  }

  bool get isConnected => socket.connected;
}
