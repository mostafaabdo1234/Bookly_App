import 'package:flutter/material.dart';

class CustomAnimatedBuilder extends StatelessWidget {
  const CustomAnimatedBuilder({super.key, required this.slidingAnimation});

  final Animation<Offset> slidingAnimation;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: slidingAnimation,
      builder: (context, _) {
        return SlideTransition(
          position: slidingAnimation,
          child: Text('Read Free Books'),
        );
      },
    );
  }
}
