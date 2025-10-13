import 'package:EZL_APP/core/resources/data_state.dart';
import 'package:EZL_APP/features/auth/services/entities/article.dart';

abstract class ArticleRepository {
  //Api method
  Future<DataState<List<ArticleEntity>>> getNewsArticles();

  //Local DB methods
  Future<List<ArticleEntity>> getSavedArticles();

  Future<void> saveArticle(ArticleEntity article);

  Future<void> removeArticle(ArticleEntity article);
}