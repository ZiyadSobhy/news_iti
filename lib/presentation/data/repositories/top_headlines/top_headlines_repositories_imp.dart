import 'package:injectable/injectable.dart';
import 'package:news_iti/presentation/data/data_source/remote_data_source/top_headlines/top_headlines_remote_data_source.dart';
import 'package:news_iti/presentation/data/models/top_headlines_model.dart';
import 'package:news_iti/presentation/data/repositories/top_headlines/top_headlines_repositories.dart';
@Injectable(as:TopHeadlinesRepositories )
class TopHeadlinesRepositoriesImp implements TopHeadlinesRepositories {
  final TopHeadlinesRemoteDataSource remoteDataSource;
@factoryMethod
TopHeadlinesRepositoriesImp({required this.remoteDataSource});

  @override
  Future<TopHeadlinesModel> getTopHeadLines() async {
    return remoteDataSource.getTopHeadLines();
  }
}
