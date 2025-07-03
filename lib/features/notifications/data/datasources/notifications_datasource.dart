import 'dart:async';

import 'package:beatask_flutter/core/services/http/base_http.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:connectivity_plus/connectivity_plus.dart';

class NotificationsDatasource {
  late IO.Socket socket;
  final BaseHttp _baseHttp;
  final String socketUrl;
  NotificationsDatasource(this._baseHttp, this.socketUrl) {
    socket = IO.io(
      socketUrl,
      <String, dynamic>{
        "transports": ["websocket"],
        "autoConnect": false,
      },
    );
  }
  final _notificationsController =
      StreamController<Map<String, dynamic>>.broadcast();
  Stream<Map<String, dynamic>> get notificationStream =>
      _notificationsController.stream;

  void connect({
    required String userId,
  }) {
    socket.io.options?['query'] = {'userId': userId};

    socket.connect();

    socket.onConnect((_) {
      print('✅ Connected to Notification Socket');
      print('✅ Connected to Notification Socket');

      // ✅ Required to receive notifications
      socket.emit('register', userId);
      print("🔐 Emitted register event for user: $userId");
    });

    socket.on('notification', (data) {
      print('📥 Notification received: $data');
      if (data is Map) {
        _notificationsController.add(Map<String, dynamic>.from(data));
      }
    });

    socket.onDisconnect((_) => print('🔌 Socket disconnected'));
    socket.onError((err) => print('❌ Socket error: $err'));
    socket.onConnectError((err) => print('❌ Connect error: $err'));

    socket.onConnectError((err) {
      print('❌ Notification Socket Connection Error: $err');
    });

    socket.onError((err) {
      print('❌ Notification Socket Error: $err');
    });

    _setupAutoReconnect();
  }

  void _setupAutoReconnect() {
    Connectivity().onConnectivityChanged.listen((result) {
      if (result.contains(ConnectivityResult.mobile) ||
          result.contains(ConnectivityResult.wifi)) {
        if (!socket.connected) {
          socket.connect();
        }
      }
    });
  }

  void disconnect() {
    socket.disconnect();
    _notificationsController.close();
    print('🔕 Socket disconnected');
  }

  bool get isConnected => socket.connected;
}
