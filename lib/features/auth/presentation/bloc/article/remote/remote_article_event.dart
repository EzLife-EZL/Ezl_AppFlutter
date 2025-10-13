import 'package:equatable/equatable.dart';

abstract class RemoteArticleEvent extends Equatable {
  const RemoteArticleEvent();

  @override
  List<Object?> get props => const [];
}

class GetArticles extends RemoteArticleEvent {
  const GetArticles();
}
