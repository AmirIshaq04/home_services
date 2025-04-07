import 'package:flutter/material.dart';

class CustomOnboardButton extends StatelessWidget {
  final int currentIndex;
  final int totalPages;
  final VoidCallback? onPressed;
  final bool isLastPage;

  const CustomOnboardButton({
    super.key,
    required this.currentIndex,
    required this.totalPages,
    this.onPressed,
    this.isLastPage = false,
  });

  @override
  Widget build(BuildContext context) {
    final double fillPercentage = (currentIndex + 1) / totalPages;

    return GestureDetector(
      onTap: onPressed,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 70,
            height: 70,
            child: CircularProgressIndicator(
              value: fillPercentage,
              strokeWidth: 3,
              backgroundColor: Colors.white.withOpacity(0.3),
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
          Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              color: Color(0xff12CCB7),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                Icons.chevron_right,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
