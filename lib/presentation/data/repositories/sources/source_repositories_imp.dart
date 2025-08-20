import 'package:injectable/injectable.dart';
import 'package:news_iti/presentation/data/data_source/remote_data_source/sources/sources_remote_data_source.dart';
import 'package:news_iti/presentation/data/models/SourceModel.dart';
import 'package:news_iti/presentation/data/repositories/sources/source_repositories.dart';
@Injectable(as: SourceRepositories)
class SourceRepositoriesImp implements SourceRepositories{
  SourceRemoteDataSource sourceRemoteDataSource;
  @factoryMethod
  SourceRepositoriesImp({required this.sourceRemoteDataSource});
  @override
  Future<SourceModel> getSourcesByCategory(String categories) async{
    return sourceRemoteDataSource.getSourcesByCategory(categories);
  }

}