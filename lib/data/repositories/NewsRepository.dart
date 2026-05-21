import 'package:dio/dio.dart';
import 'package:news_app/data/models/ArticleModel.dart';

class NewsRepository
{
  final Dio _dio;

  NewsRepository(this._dio);

  final String _stringApiKey = '357c683838a746109ba2b6f718d5455f';

  Future<List<ArticleModel>> fetchTopHeadlines() async
  {
    try
        {
          final response = await _dio.get('https://newsapi.org/v2/everything?q=keyword&apiKey=$_stringApiKey');

          if (response.statusCode == 200)
          {
            List listData = response.data['articles'];
            return listData.map((item) => ArticleModel.fromJson(item)).toList();
          }

          return [];
        }
    catch(e)
    {
      throw Exception('Gagal mengambil berita');
    }
  }
}