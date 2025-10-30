import 'package:bookly_app/core/utils/styles.dart';
import 'package:bookly_app/features/search/presentaion/views/widgets/custom_search_textfield.dart';
import 'package:bookly_app/features/search/presentaion/views/widgets/search_result_listview.dart';
import 'package:flutter/material.dart';

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomSearchTextfield(),
          SizedBox(height: 16),
          Text('Search result', style: Styles.textStyle16),
          SizedBox(height: 16),
          Expanded(child: SearchResultListview()),
        ],
      ),
    );
  }
}
