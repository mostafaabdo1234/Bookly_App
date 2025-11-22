import 'package:bookly_app/core/models/book_model/book_model.dart';
import 'package:bookly_app/features/home/presentaion/views/widgets/books_details_section.dart';
import 'package:bookly_app/features/home/presentaion/views/widgets/custom_book_details_appbar.dart';
import 'package:bookly_app/features/home/presentaion/views/widgets/similar_books_section.dart';
import 'package:flutter/material.dart';

class BookDetailsBody extends StatelessWidget {
  const BookDetailsBody({super.key, required this.bookModel});
  final BookModel bookModel;
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Column(
            children: [
              CustomBookDetailsAppbar(),
              BooksDetailsSection(bookModel: bookModel,),
              Expanded(child: SizedBox(height: 35)),
              SimilarBooksSection(),
            ],
          ),
        ),
      ],
    );
  }
}
