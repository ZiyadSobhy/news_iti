import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_iti/presentation/data/models/top_headlines_model.dart';
import 'package:news_iti/presentation/domain/use_case/top_headlines/top_headlines_use_case.dart';
@injectable
class ToHeadlinesCubit extends Cubit<ToHeadlinesSate> {
  TopHeadlinesUseCase topHeadlinesUseCase;
@factoryMethod
  ToHeadlinesCubit(this.topHeadlinesUseCase) : super(ToHeadlinesLoading());

  Future<void> getTopHeadLines() async {
    try {
      ToHeadlinesLoading();
      final response = await topHeadlinesUseCase.getTopHeadLines();
      emit(ToHeadlinesSuccess(response));
    } catch (error) {
      emit(ToHeadlinesFailure(error.toString()));
    }
  }
}

sealed class ToHeadlinesSate {}

class ToHeadlinesLoading extends ToHeadlinesSate {}

class ToHeadlinesSuccess extends ToHeadlinesSate {
  TopHeadlinesModel topHeadlinesModel;

  ToHeadlinesSuccess(this.topHeadlinesModel);
}

class ToHeadlinesFailure extends ToHeadlinesSate {
  String message;

  ToHeadlinesFailure(this.message);
}
