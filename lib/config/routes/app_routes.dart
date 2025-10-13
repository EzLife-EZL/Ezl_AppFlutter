import 'package:flutter/material.dart';
import 'package:EZL_APP/features/auth/services/entities/article.dart';
import 'package:EZL_APP/features/auth/presentation/page/article_detail/article_detail.dart';

class AppRoutes {
  static const articleDetails = '/ArticleDetails';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case articleDetails:
        final article = settings.arguments as ArticleEntity;
        return MaterialPageRoute(
          builder: (_) => ArticleDetailsView(article: article),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Route not found')),
          ),
        );
    }
  }
}
