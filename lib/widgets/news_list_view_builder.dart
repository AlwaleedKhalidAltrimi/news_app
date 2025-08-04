import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:news_app/cubits/news_cubit/news_state.dart';
import '../cubits/news_cubit/news_cubit.dart';
import '../services/news_service.dart';
import 'news_list_view.dart';

class NewsListViewBuilder extends StatelessWidget {
  const NewsListViewBuilder({super.key, required this.category});

  final String category;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          NewsCubit(NewsService(Dio()))..fetchNews(category: category),
      child: BlocBuilder<NewsCubit, NewsState>(
        builder: (context, state) {
          if (state is NewsLoading) {
            return const SliverFillRemaining(
              child: Center(
                child: CircularProgressIndicator(color: Colors.black),
              ),
            );
          } else if (state is NewsFailure) {
            return const SliverFillRemaining(
              child: Center(
                child: Text(
                  'Oops there was an error, try later',
                  style: TextStyle(fontSize: 16, color: Colors.black),
                ),
              ),
            );
          } else if (state is NewsSuccess) {
            return NewsListView(articles: state.articles);
          } else {
            return const SliverFillRemaining(
              hasScrollBody: false,
              child: SizedBox.shrink(),
            );
          }
        },
      ),
    );
  }
}
