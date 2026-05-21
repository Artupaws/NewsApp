import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:news_app/logic/cubits/news_cubit.dart';
import 'package:news_app/data/repositories/NewsRepository.dart';

final sl = GetIt.instance;

Future<void> init() async
{
  sl.registerLazySingleton(() =>NewsCubit(sl<NewsRepository>()));
  
  sl.registerLazySingleton(() => Dio());

  sl.registerLazySingleton(() => NewsRepository(sl<Dio>()));
}