import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_iti/core/widgets/articles_screen.dart';


import '../core/widgets/divider.dart';

class ArticlesScreen extends StatelessWidget {
  const ArticlesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sports',style: TextStyle(
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
          color: Colors.black
        ),),
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              ListView.separated(
                separatorBuilder: (context, index) =>   DividerRow(),
                itemCount: 10,
                physics: NeverScrollableScrollPhysics(),

                shrinkWrap: true,
          
                itemBuilder: (context, index) => ArticlesScreenCard(),)
          
            ],
          ),
        ),
      ),
    );
  }
}
