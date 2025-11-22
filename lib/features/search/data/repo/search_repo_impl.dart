import 'package:bookly_app/core/errors/failure.dart';
import 'package:bookly_app/core/models/book_model/book_model.dart';
import 'package:bookly_app/core/utils/api_server.dart';
import 'package:bookly_app/features/search/data/repo/search_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class SearchRepoImpl extends SearchRepo {
  @override
  Future<Either<Failure, List<BookModel>>> searchBookItems({
    required String nameBook,
  }) async {
    try {
      var data = await ApiServer(
        Dio(),
      ).get(endPoint: 'volumes?Filtering=free-ebooks&q=$nameBook');
      List<BookModel> listBooks = [];
      for (var book in data['items']) {
        listBooks.add(BookModel.fromJson(book));
      }
      return right(listBooks);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(errMessage: e.toString()));
    }
  }
}
