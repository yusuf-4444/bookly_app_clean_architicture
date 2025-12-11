import 'package:bookly_app/core/network/api_services.dart';
import 'package:bookly_app/core/network/dio_factory.dart';
import 'package:bookly_app/features/home/data/repos/home_repo.dart';
import 'package:bookly_app/features/home/logic/featured%20books%20cubit/featured_books_cubit.dart';
import 'package:bookly_app/features/home/logic/newest%20books%20cubit%20/newest_books_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

GetIt getIt = GetIt.instance;

Future<void> setUpGetIT() async {
  Dio dio = DioFactory.getDio();

  getIt.registerLazySingleton<Dio>(() => dio);
  getIt.registerLazySingleton<ApiServices>(() => ApiServices(dio));

  getIt.registerLazySingleton<HomeRepo>(() => HomeRepo(apiServices: getIt()));

  getIt.registerFactory<FeaturedBooksCubit>(() => FeaturedBooksCubit(getIt()));
  getIt.registerFactory(() => NewestBooksCubit(getIt()));
}
