import 'package:EZL_APP/core/usecases/usecase.dart';
import 'package:EZL_APP/features/auth/services/entities/article.dart';
import 'package:EZL_APP/features/auth/services/repository/article_repository.dart';

class SaveArticleUseCase implements UseCase<void, ArticleEntity> {

  final ArticleRepository _articleRepository;

  SaveArticleUseCase(this._articleRepository);

  @override
  Future<void> call(ArticleEntity ? params) {
    return _articleRepository.saveArticle(params!);
  }
}
