import '../../models/top_headlines_model.dart';

abstract class TopHeadlinesRepositories{

  Future<TopHeadlinesModel> getTopHeadLines();


}