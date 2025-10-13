import 'package:EZL_APP/core/usecases/usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:EZL_APP/features/auth/presentation/bloc/article/local/local_article_event.dart';
import 'package:EZL_APP/features/auth/presentation/bloc/article/local/local_article_state.dart';

import 'package:EZL_APP/features/auth/services/usecase/get_saved_article.dart';
import 'package:EZL_APP/features/auth/services/usecase/save_article.dart';
import 'package:EZL_APP/features/auth/services/usecase/remove_article.dart';

class LocalArticleBloc extends Bloc<LocalArticleEvent, LocalArticleState> {
  final GetSavedArticleUseCase _getSavedArticleUseCase;
  final SaveArticleUseCase _saveArticleUseCase;
  final RemoveArticleUseCase _removeArticleUseCase;

  LocalArticleBloc(
    this._getSavedArticleUseCase,
    this._saveArticleUseCase,
    this._removeArticleUseCase,
  ) : super(const LocalArticleLoading()){
    on <GetSavedArticles>((event, emit) => onGetSavedArticles(emit));
    on <SaveArticle>(_onSaveArticle);
    on <RemoveArticle>(_onRemoveArticle);
  }

  void onGetSavedArticles(Emitter<LocalArticleState> emit) async {
    final articles = await _getSavedArticleUseCase(NoParams());
    emit(LocalArticleDone(articles: articles));
  }

  void _onRemoveArticle(RemoveArticle removeArticle, Emitter<LocalArticleState> emit) async {
    await _removeArticleUseCase(removeArticle.article);
    final articles = await _getSavedArticleUseCase(NoParams());
    emit(LocalArticleDone(articles: articles));
  }

  void _onSaveArticle(SaveArticle saveArticle, Emitter<LocalArticleState> emit) async {
    await _saveArticleUseCase(saveArticle.article);
    final articles = await _getSavedArticleUseCase(NoParams());
    emit(LocalArticleDone(articles: articles));
  }
}