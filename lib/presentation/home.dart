import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_iti/core/route_manger.dart';
import 'package:news_iti/core/widgets/articles_card.dart';
import 'package:news_iti/core/widgets/category_card.dart';
import 'package:news_iti/core/widgets/divider.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 450.h,
                child: GridView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: 10,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 4,
                    mainAxisSpacing: 4,
                    childAspectRatio: 0.5,
                  ),
                  itemBuilder:
                      (context, index) => CategoryCard(
                        onTap: () {
                          Navigator.pushNamed(context, RouteManger.articles);
                        },
                      ),
                ),
              ),
              SizedBox(height: 8.h),
              DividerRow(),
              SizedBox(height: 16.h),
              ListView.separated(
                separatorBuilder: (context, index) => DividerRow(),
                itemCount: 10,
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,

                itemBuilder: (context, index) => ArticlesCard(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
