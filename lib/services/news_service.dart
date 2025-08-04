import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:news_app/models/article_model.dart';

class NewsService {
  final Dio dio;
  final String baseUrl = 'https://newsapi.org/v2';
  final String apiKey = '046e92f324a74fc3a13ec160acaada21';

  NewsService(this.dio);

  Future<List<ArticleModel>> getTopHeadlines({required String category}) async {
    try {
      Response response = await dio.get(
          '$baseUrl/top-headlines?country=us&apiKey=$apiKey&category=$category');

      return (response.data['articles'] as List)
          .map((article) => ArticleModel.fromJson(article))
          .toList();
    } on DioException catch (e) {
      final String errorMessage =
          e.response?.data['message'] ?? 'oops there was an error, try later';
      throw Exception(errorMessage);
    } catch (e) {
      log(e.toString());
      throw Exception('oops there was an error, try later');
    }
  }
}
