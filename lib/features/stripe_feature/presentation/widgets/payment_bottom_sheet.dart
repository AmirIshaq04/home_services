import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

class PaymentBottomSheet extends StatelessWidget {
  final VoidCallback onPayTap;
  final String totalFee;

  const PaymentBottomSheet({
    required this.onPayTap,
    required this.totalFee,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: MediaQuery.of(context).viewInsets, // handles keyboard
      child: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Enter Card Details",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              CardField(
                onCardChanged: (card) {},
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Card Details",
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: onPayTap,
                child: Text(
                  "Authorize \$${totalFee}",
                  style: TextStyle(color: Colors.amber),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
