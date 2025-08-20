import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_iti/di/di.dart';
import 'package:news_iti/news_app.dart';
import 'package:news_iti/presentation/presenation/view_model/source/source_view_model.dart';
import 'package:news_iti/presentation/presenation/view_model/top_headlines/top_headlines_view_model.dart';

void main() {
  configureDependencies();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create:
              (context) => getIt<ToHeadlinesCubit>(),
        ),
        BlocProvider(
          create:
              (context) => getIt<SourceCubit>(),
        ),
      ],
      child: const NewsApp(),
    ),
  );
}
