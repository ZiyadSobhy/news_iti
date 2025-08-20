import 'package:injectable/injectable.dart';
import 'package:news_iti/presentation/data/models/SourceModel.dart';
import 'package:news_iti/presentation/data/repositories/sources/source_repositories.dart';
@injectable
class SourceUseCase {
  SourceRepositories sourceRepositories;
@factoryMethod
  SourceUseCase({required this.sourceRepositories});

  Future<SourceModel> getSourcesByCategory(String categories) {
    return sourceRepositories.getSourcesByCategory(categories);
  }
}
