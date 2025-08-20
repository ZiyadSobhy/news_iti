import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_iti/core/assets_manger.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, this.onTap});

  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:onTap,
      child: Padding(
        padding: REdgeInsets.all(8.0),
        child: Column(
          children: [
            ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: Image.asset(ImageManger.image, height: 100.h,
                  width: 100.w,
                  fit: BoxFit.cover,)),
            SizedBox(height: 8.h,),
            Text('Sports', style: TextStyle(
                color: Colors.black,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500
            ),)
          ],
        ),
      ),
    );
  }
}
