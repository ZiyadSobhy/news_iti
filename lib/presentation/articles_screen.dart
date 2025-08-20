import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_iti/core/widgets/articles_screen.dart';
import 'package:news_iti/presentation/presenation/view_model/source/source_view_model.dart';

import '../core/widgets/divider.dart';

class ArticlesScreen extends StatefulWidget {
  const ArticlesScreen({super.key});

  @override
  State<ArticlesScreen> createState() => _ArticlesScreenState();
}

class _ArticlesScreenState extends State<ArticlesScreen> {
  late String category;

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    category = ModalRoute.of(context)?.settings.arguments as String;
    log(category);
    BlocProvider.of<SourceCubit>(context).getSourcesByCategory(category);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          category,
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              BlocConsumer<SourceCubit, SourceState>(
                builder: (context, state) {
                  if (state is SourceLoading) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (state is SourceSuccess) {
                    final articles = state.sourcesModel.articles ?? [];
                    if (articles.isEmpty) {
                      return const Center(child: Text("No articles found"));
                    }
                    return ListView.separated(
                      separatorBuilder: (context, index) => DividerRow(),
                      itemCount: articles.length,
                      physics: NeverScrollableScrollPhysics(),

                      shrinkWrap: true,

                      itemBuilder:
                          (context, index) => ArticlesScreenCard(
                            image: articles[index].urlToImage ?? '',
                            title: articles[index].title ?? '',
                            description: articles[index].description ?? '',
                          ),
                    );
                  }
                  if (state is SourceFailure) {
                    return Center(child: Text("Error: ${state.message}"));
                  }
                  return const SizedBox.shrink();
                },
                listener: (context, state) {
                  if (state is SourceFailure) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.message)),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
