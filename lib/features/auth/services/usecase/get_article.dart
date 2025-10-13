import 'package:EZL_APP/core/resources/data_state.dart';
import 'package:EZL_APP/core/usecases/usecase.dart';
import 'package:EZL_APP/features/auth/services/entities/article.dart';
import 'package:EZL_APP/features/auth/services/repository/article_repository.dart';

class GetArticleUseCase implements UseCase<DataState<List<ArticleEntity>>, void> {
  final ArticleRepository _articleRepository;

  GetArticleUseCase(this._articleRepository);

  @override
  Future<DataState<List<ArticleEntity>>> call(void params) {
    return _articleRepository.getNewsArticles();
  }

}
