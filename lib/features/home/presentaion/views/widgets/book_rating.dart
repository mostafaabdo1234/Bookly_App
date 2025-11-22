import 'package:bookly_app/core/utils/styles.dart';
import 'package:flutter/material.dart';

class BookRating extends StatelessWidget {
  const BookRating({
    super.key,
    this.mainAxisAlignment = MainAxisAlignment.start, required this.count,
  });
  final MainAxisAlignment mainAxisAlignment;
  final int count;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainAxisAlignment,
      children: [
        Text('Page count', style: Styles.textStyle14),
        SizedBox(width: 8),
        Opacity(opacity: 0.5, child: Text('($count)', style: Styles.textStyle14)),
      ],
    );
  }
}
