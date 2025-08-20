import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_iti/core/route_manger.dart';
import 'package:news_iti/core/widgets/articles_card.dart';
import 'package:news_iti/core/widgets/category_card.dart';
import 'package:news_iti/core/widgets/divider.dart';
import 'package:news_iti/presentation/data/models/categorie_model.dart';
import 'package:news_iti/presentation/data/models/top_headlines_model.dart';
import 'package:news_iti/presentation/presenation/view_model/top_headlines/top_headlines_view_model.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    BlocProvider.of<ToHeadlinesCubit>(context).getTopHeadLines();
  }

  @override
  Widget build(BuildContext context) {
    List<CategoryModel> category = CategoryModel.categories;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 550.h,
                child: GridView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: category.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 4,
                    mainAxisSpacing: 4,
                    childAspectRatio: 0.5,
                  ),
                  itemBuilder:
                      (context, index) => CategoryCard(
                        name: category[index].title,
                        image: category[index].imagePath,
                        onTap: () {
                          Navigator.pushNamed(context, RouteManger.articles,arguments: category[index].title);
                        },
                      ),
                ),
              ),
              SizedBox(height: 8.h),
              DividerRow(),
              SizedBox(height: 16.h),
              BlocConsumer<ToHeadlinesCubit, ToHeadlinesSate>(
                listener: (context, state) {
                  if (state is ToHeadlinesFailure) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(state.message)));
                  }
                },
                builder: (context, state) {
                  if (state is ToHeadlinesLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is ToHeadlinesSuccess) {
                    final articles = state.topHeadlinesModel.articles ?? [];
                    return ListView.separated(
                      separatorBuilder: (context, index) => const DividerRow(),
                      itemCount: articles.length,
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder:
                          (context, index) =>
                              ArticlesCard(article: articles[index]),
                    );
                  } else if (state is ToHeadlinesFailure) {
                    return Center(child: Text("Error: ${state.message}"));
                  }

                  // Default case
                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
