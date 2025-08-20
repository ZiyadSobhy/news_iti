import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, this.onTap, required this.image, required this.name});

  final void Function()? onTap;
  final String image;
  final String name;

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
                child: Image.asset(image, height: 100.h,
                  width: 100.w,
                  fit: BoxFit.cover,)),
            SizedBox(height: 8.h,),
            Text(name, style: TextStyle(
                color: Colors.black,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500
            ),)
          ],
        ),
      ),
    );
  }
}
