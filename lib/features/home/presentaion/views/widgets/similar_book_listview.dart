import 'package:bookly_app/features/home/presentaion/views/widgets/custom_book_image.dart';
import 'package:flutter/material.dart';

class SimilarBookListview extends StatelessWidget {
  const SimilarBookListview({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * .15,
      child: Padding(
        padding: const EdgeInsets.only(left: 12),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return CustomBookImage(imageUrl: 'https://i.etsystatic.com/12707189/r/il/9459c7/3154225373/il_570xN.3154225373_kotx.jpg',);
          },
        ),
      ),
    );
  }
}
