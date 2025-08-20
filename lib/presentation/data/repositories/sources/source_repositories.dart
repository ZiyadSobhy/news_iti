

import 'package:news_iti/presentation/data/models/SourceModel.dart';

abstract class SourceRepositories{

  Future<SourceModel> getSourcesByCategory(String categories);
}