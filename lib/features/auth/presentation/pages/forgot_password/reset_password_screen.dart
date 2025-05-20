import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('🖼️ Building ResetPasswordScreen');
    return Scaffold(
      backgroundColor: Colors.amber,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "data",
            style: TextStyle(fontSize: 50, color: Colors.blue),
          ),
        ],
      ),
    );
  }
}
