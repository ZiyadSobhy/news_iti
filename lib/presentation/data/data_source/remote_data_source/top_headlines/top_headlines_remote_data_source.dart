import 'package:news_iti/presentation/data/models/top_headlines_model.dart';

abstract class TopHeadlinesRemoteDataSource {
  Future<TopHeadlinesModel>getTopHeadLines();
}
