import 'package:EZL_APP/features/auth/data/data_source/local/app_database.dart';
import 'package:EZL_APP/features/auth/data/data_source/remote/news_api_service.dart';
import 'package:EZL_APP/features/auth/data/repository/article_repository_impl.dart';
import 'package:EZL_APP/features/auth/presentation/bloc/article/local/local_article_bloc.dart';
import 'package:EZL_APP/features/auth/presentation/bloc/article/remote/remote_article_bloc.dart';
import 'package:EZL_APP/features/auth/services/repository/article_repository.dart';
import 'package:EZL_APP/features/auth/services/usecase/get_article.dart';
import 'package:EZL_APP/features/auth/services/usecase/get_saved_article.dart';
import 'package:EZL_APP/features/auth/services/usecase/remove_article.dart';
import 'package:EZL_APP/features/auth/services/usecase/save_article.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

final sl = GetIt.instance; //sl: service locator

Future<void> initializeDependencies() async {

  final database = await $FloorAppDatabase
      .databaseBuilder('app_database.db')
      .build();
  sl.registerSingleton<AppDatabase>(database);

  //Dio
  sl.registerSingleton<Dio>(Dio());

  //Dependencies for Article feature
  sl.registerSingleton<NewsApiService>(NewsApiService(sl()));

  //Repository
  sl.registerSingleton<ArticleRepository>(
    ArticleRepositoryImpl(sl(), sl())
  );

  //UseCases
  sl.registerSingleton<GetArticleUseCase>(
    GetArticleUseCase(sl())
  );

  sl.registerSingleton<GetSavedArticleUseCase>(
    GetSavedArticleUseCase(sl())
  );

  sl.registerSingleton<SaveArticleUseCase>(
    SaveArticleUseCase(sl())
  );

  sl.registerSingleton<RemoveArticleUseCase>(
    RemoveArticleUseCase(sl())
  );

  //Blocs
  sl.registerFactory<RemoteArticleBloc>(
    () => RemoteArticleBloc(sl())
  );

  sl.registerFactory<LocalArticleBloc>(
    () => LocalArticleBloc(
      sl(),
      sl(),
      sl(),
    ),
  );
}