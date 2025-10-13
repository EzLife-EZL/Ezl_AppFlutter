import 'package:EZL_APP/core/usecases/usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:EZL_APP/core/resources/data_state.dart';
import 'package:EZL_APP/features/auth/presentation/bloc/article/remote/remote_article_event.dart';
import 'package:EZL_APP/features/auth/presentation/bloc/article/remote/remote_article_state.dart';
import '../../../../services/usecase/get_article.dart';
import 'package:EZL_APP/features/auth/services/entities/article.dart';

class RemoteArticleBloc extends Bloc<RemoteArticleEvent, RemoteArticleState> {
  final GetArticleUseCase _getArticleUseCase;

  RemoteArticleBloc(this._getArticleUseCase)
      : super(const RemoteArticleLoading()) {
    on<GetArticles>(_onGetArticles);
  }

  Future<void> _onGetArticles(
    GetArticles event,
    Emitter<RemoteArticleState> emit,
  ) async {
    emit(const RemoteArticleLoading());

    final dataState = await _getArticleUseCase(NoParams());

    if (dataState is DataSuccess<List<ArticleEntity>>) {
      final articles = dataState.data ?? const <ArticleEntity>[];
      emit(RemoteArticleDone(articles));
    } else if (dataState is DataFailed) {
      print(dataState.error!.message);
      emit(RemoteArticleError(dataState.error!));
    } else {
      // fallback an toàn nếu DataState không phải 2 loại trên
      emit(const RemoteArticleDone(<ArticleEntity>[]));
    }
  }
}
