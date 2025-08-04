import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/cubits/news_cubit/news_state.dart';
import 'package:news_app/services/news_service.dart';

class NewsCubit extends Cubit<NewsState> {
  final NewsService newsService;

  NewsCubit(this.newsService) : super(NewsInitial());

  void fetchNews({required String category}) async {
    emit(NewsLoading());

    try {
      final articles = await newsService.getTopHeadlines(category: category);
      emit(NewsSuccess(articles));
    } catch (e) {
      emit(NewsFailure(e.toString()));
    }
  }
}
