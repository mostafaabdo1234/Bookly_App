import 'package:bookly_app/core/errors/failure.dart';
import 'package:bookly_app/core/utils/api_server.dart';
import 'package:bookly_app/core/models/book_model/book_model.dart';
import 'package:bookly_app/features/home/data/repo/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class HomeRepoImpl extends HomeRepo {
  final ApiServer apiServer;

  HomeRepoImpl(this.apiServer);
  @override
  Future<Either<Failure, List<BookModel>>> fetchNewestBooks() async {
    try {
      var data = await apiServer.get(
        endPoint:
            'volumes?Filtering=free-ebooks&Sorting=newest&q=sports',
      );
      List<BookModel> listBooks = [];
      for (var item in data['items']) {
        listBooks.add(BookModel.fromJson(item));
      }
      return right(listBooks);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(errMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<BookModel>>> fetchFeaturedBooks() async {
    try {
      var data = await apiServer.get(
        endPoint: 'volumes?Filtering=free-ebooks&q=history',
      );
      List<BookModel> listBooks = [];
      for (var item in data['items']) {
        listBooks.add(BookModel.fromJson(item));
      }
      return right(listBooks);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(errMessage: e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, List<BookModel>>> fetchSimilarBooks({required String category})async {
    try {
      var data = await apiServer.get(
        endPoint: 'volumes?Filtering=free-ebooks&Sorting=relevance&q=shopping',
      );
      List<BookModel> listBooks = [];
      for (var item in data['items']) {
        listBooks.add(BookModel.fromJson(item));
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
