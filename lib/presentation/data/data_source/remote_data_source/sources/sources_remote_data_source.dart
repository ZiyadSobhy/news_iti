import 'package:news_iti/presentation/data/models/SourceModel.dart';


abstract class SourceRemoteDataSource{
  Future<SourceModel>getSourcesByCategory(String categories);

}