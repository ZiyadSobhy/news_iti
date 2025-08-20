import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:news_iti/presentation/data/data_source/remote_data_source/top_headlines/top_headlines_remote_data_source.dart';
import 'package:news_iti/presentation/data/models/top_headlines_model.dart';
@Injectable(as: TopHeadlinesRemoteDataSource)
class TopHeadlinesApiDataSource implements TopHeadlinesRemoteDataSource {
  @override
  Future<TopHeadlinesModel> getTopHeadLines() async {
    Dio dio = Dio(
      BaseOptions(
        baseUrl: 'https://newsapi.org/v2/',
        queryParameters: {
          'apiKey': '2ab6695a40624aa88045c851637507db',
          'country':'us'
        }
      ),
    );
    final response = await dio.get('top-headlines');
    return TopHeadlinesModel.fromJson(response.data);
  }
}
