import 'package:injectable/injectable.dart';
import 'package:news_iti/presentation/data/repositories/top_headlines/top_headlines_repositories.dart';

import '../../../data/models/top_headlines_model.dart';
@injectable
class TopHeadlinesUseCase {
  TopHeadlinesRepositories topHeadlinesRepositories;
@factoryMethod
  TopHeadlinesUseCase({required this.topHeadlinesRepositories});

  Future<TopHeadlinesModel> getTopHeadLines() {
    return topHeadlinesRepositories.getTopHeadLines();
  }
}
