import 'package:bookly_app/core/utils/styles.dart';
import 'package:bookly_app/features/home/presentaion/views/widgets/newest_books_listview.dart';
import 'package:bookly_app/features/home/presentaion/views/widgets/custom_app_bar.dart';
import 'package:bookly_app/features/home/presentaion/views/widgets/feature_item_listview.dart';
import 'package:flutter/material.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomAppBar(),
              SizedBox(height: 18),
              FeatureItemListview(),
              SizedBox(height: 25),
              Padding(
                padding: const EdgeInsets.only(left: 24),
                child: Text('Newest Books', style: Styles.textStyle18),
              ),
              SizedBox(height: 25),
            ],
          ),
        ),
        SliverFillRemaining(child: NewestBooksListview()),
      ],
    );
  }
}
