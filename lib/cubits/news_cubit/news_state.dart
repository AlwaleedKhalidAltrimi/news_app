import 'package:news_app/models/article_model.dart';

abstract class NewsState {}

class NewsInitial extends NewsState {}

class NewsLoading extends NewsState {}

class NewsSuccess extends NewsState {
  final List<ArticleModel> articles;

  NewsSuccess(this.articles);
}

class NewsFailure extends NewsState {
  final String errorMessage;

  NewsFailure(this.errorMessage);
}
