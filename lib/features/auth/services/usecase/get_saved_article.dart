import 'package:EZL_APP/core/usecases/usecase.dart';
import 'package:EZL_APP/features/auth/services/entities/article.dart';
import 'package:EZL_APP/features/auth/services/repository/article_repository.dart';

class GetSavedArticleUseCase implements UseCase<List<ArticleEntity>, NoParams> {

  final ArticleRepository _articleRepository;

  GetSavedArticleUseCase(this._articleRepository);

  @override
  Future<List<ArticleEntity>> call(NoParams params) {
    return _articleRepository.getSavedArticles();
  }

}
