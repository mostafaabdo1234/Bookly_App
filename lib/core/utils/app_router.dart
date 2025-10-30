import 'package:bookly_app/features/home/presentaion/views/book_details.dart';
import 'package:bookly_app/features/home/presentaion/views/home.dart';
import 'package:bookly_app/features/search/presentaion/views/search_view.dart';
import 'package:bookly_app/features/splash/presentation/views/splash_view.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static const kHome = '/Home';
  static const kBookDetails = '/BookDetails';
  static const kSearchView = '/SearchView';
  static final route = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => SplashView()),
      GoRoute(path: kHome, builder: (context, state) => Home()),
      GoRoute(path: kBookDetails, builder: (context, state) => BookDetails()),
      GoRoute(path: kSearchView, builder: (context, state) => SearchView()),
    ],
  );
}
