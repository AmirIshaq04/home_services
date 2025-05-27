import 'dart:async';
import 'package:flutter/material.dart';

class TransitionPage extends StatefulWidget {
  final List<String> images;
  final ValueChanged<int>? onPageChanged; // <-- NEW

  const TransitionPage({super.key, required this.images, this.onPageChanged});

  @override
  State<TransitionPage> createState() => _CardTransitionState();
}

class _CardTransitionState extends State<TransitionPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  int _currentIndex = 0;
  bool _isAnimating = false;

  late String _fromImage;
  late String _toImage;

  @override
  void initState() {
    super.initState();

    _fromImage = widget.images[0];
    _toImage = widget.images[1 % widget.images.length];

    _controller = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
  
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    Timer.periodic(Duration(seconds: 3), (timer) {
      if (!_isAnimating) {
        _startAnimation();
      }
    });
  }

  void _startAnimation() {
    final nextIndex = (_currentIndex + 1) % widget.images.length;

    // Cache images at animation start
    _fromImage = widget.images[_currentIndex];
    _toImage = widget.images[nextIndex];

    _isAnimating = true;

    _controller.forward(from: 0).then((_) {
      setState(() {
        _currentIndex = nextIndex;
        _isAnimating = false;
      });
      widget.onPageChanged?.call(_currentIndex); // <-- Notify parent
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final double progress = _animation.value;

        final double topCardDx = progress * 300;
        final double bottomCardDx = 300 * (1 - progress);

        return Stack(
          children: [
            // Card B (coming in)
            Transform.translate(
              offset: Offset(bottomCardDx, 0),
              child: Transform.scale(
                scale: 0.95 + (0.05 * progress),
                child: Opacity(
                  opacity: 0.5 + (0.5 * progress),
                  child: _buildCard(_toImage),
                ),
              ),
            ),
            // Card A (currently on top)
            Transform.translate(
              offset: Offset(topCardDx, 0),
              child: Transform.scale(
                scale: 1.0 - (0.05 * progress),
                child: _buildCard(_fromImage),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCard(String imagePath) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
    );
  }
}
