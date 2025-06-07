import 'dart:convert';
import 'dart:io';

import 'package:beatask_flutter/core/common/constants/api_strings.dart';
import 'package:beatask_flutter/core/env/environment.dart';
import 'package:beatask_flutter/core/error/exception.dart';
import 'package:beatask_flutter/core/services/http/base_http.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/features/customer/data/models/Message_model.dart';
import 'package:dio/dio.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class MessagesSocketsDataSource {
  late IO.Socket socket;
  final BaseHttp _baseHttp;

  MessagesSocketsDataSource(this._baseHttp) {
    socket = IO.io(
      "https://3ae4-2401-ba80-a353-9911-c037-7d2c-7109-195e.ngrok-free.app",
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
      // print('📥 New message: $data');
    });
    socket.onDisconnect((_) => print('🔌 Disconnected from socket'));
  }

  void sendMessage(Map<String, dynamic> messageData) {
    socket.emit('sendMessage', messageData);
  }

  void disConnect() {
    socket.disconnect();
  }

  Future<List<MessageModel>> fetchMessages(
      String currentUserId, String otherUserId) async {
    try {
      var response = await _baseHttp.get(
        endPointURL: "${ApiKeys.messages}/$currentUserId/$otherUserId",
      );

      if (response is List) {
        return response
            .map((e) => MessageModel.fromJson(e as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception("Unexpected response format: expected a list");
      }
    } on DioException catch (dioError) {
      kLog("Dio error: ${dioError.message}");
      throw Exception("Failed to fetch messages (network error)");
    } catch (e) {
      kLog("Unexpected error: $e");
      throw Exception("Failed to fetch messages: $e");
    }
  }
}
