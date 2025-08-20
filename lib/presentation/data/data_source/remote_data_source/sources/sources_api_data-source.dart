import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:news_iti/presentation/data/data_source/remote_data_source/sources/sources_remote_data_source.dart';
import 'package:news_iti/presentation/data/models/SourceModel.dart';
@Injectable(as: SourceRemoteDataSource)
class SourceApiDataSource implements SourceRemoteDataSource {
  @override
  Future<SourceModel> getSourcesByCategory(String categories) async {
    Dio dio = Dio(
      BaseOptions(
        baseUrl: 'https://newsapi.org/v2/',
      ),
    );

    final response = await dio.get(
      'top-headlines',
      queryParameters: {
        'category': categories,
        'apiKey': '2ab6695a40624aa88045c851637507db',
      },
    );
    return SourceModel.fromJson(response.data);
  }
}
