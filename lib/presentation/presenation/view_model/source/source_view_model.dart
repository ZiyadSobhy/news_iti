import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_iti/presentation/data/models/SourceModel.dart';
import 'package:news_iti/presentation/domain/use_case/sources/source_use_case.dart';
@injectable
class SourceCubit extends Cubit<SourceState> {
  SourceUseCase sourceUseCase;
@factoryMethod
  SourceCubit(this.sourceUseCase) : super(SourceLoading());

  Future<void> getSourcesByCategory(String categories) async {
    try {
      emit(SourceLoading());
      final response = await sourceUseCase.getSourcesByCategory(categories);
      emit(SourceSuccess(response));
    } catch (error) {
      emit(SourceFailure(error.toString()));
    }
  }
}

sealed class SourceState {}

class SourceLoading extends SourceState {}

class SourceSuccess extends SourceState {
  SourceModel sourcesModel;

  SourceSuccess(this.sourcesModel);
}

class SourceFailure extends SourceState {
  String message;

  SourceFailure(this.message);
}
