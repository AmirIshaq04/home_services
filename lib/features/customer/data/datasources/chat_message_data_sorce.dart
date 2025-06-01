import 'dart:convert';
import 'dart:io';

import 'package:beatask_flutter/core/common/constants/api_strings.dart';
import 'package:beatask_flutter/core/env/environment.dart';
import 'package:beatask_flutter/core/error/exception.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/core/services/http/base_http.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/features/customer/data/models/Message_model.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class MessagesSocketsDataSource {
  late IO.Socket socket;
  final BaseHttp _baseHttp;

  MessagesSocketsDataSource(this._baseHttp) {
    socket = IO.io(
      "https://a0a3-2407-d000-f-d6be-f07e-fe83-92ad-cd28.ngrok-free.app",
      <String, dynamic>{
        "transports": ["websocket"],
        "autoConnect": false,
      },
    );
  }

  void connect() {
    socket.connect();
    socket.onConnect((_) {
      print('✅ Connected to Socket.IO');
    });
    socket.on("receiveMessage", (data) {
      print('📥 New message: $data');
    });
    socket.onDisconnect((_) => print('🔌 Disconnected from socket'));
  }

  void sendMessage(Map<String, dynamic> messageData) {
    socket.emit('sendMessage', messageData);
  }

  void disConnect() {
    socket.disconnect();
  }

  Future<List<MessageModel>> fetchMessages(String user1, String user2) async {
    var response = await _baseHttp.get(
      endPointURL: ApiKeys.messages,
      queryParameters: {
        'sender': user1,
        'receiver': user2,
      },
    );

    final dioResponse = _baseHttp.lastResponse;
    if (dioResponse?.statusCode == 200) {
      return (dioResponse?.data as List)
          .map((e) => MessageModel.fromJson(e))
          .toList();
    } else {
      throw Exception("Failed to fetch messages");
    }
  }





}
