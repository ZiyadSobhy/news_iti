import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../assets_manger.dart';

class ArticlesScreenCard extends StatelessWidget {
  const ArticlesScreenCard({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16.r)),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ClipRRect(
                borderRadius: BorderRadius.circular(32.r),
                child: Image.asset(ImageManger.image,height: 120.h,width: 120.w,fit: BoxFit.cover,)),
          ),
          Expanded(
            child: Padding(
              padding:  REdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Home Depot maintains full-year forecast even a ksnkgkgnklsdng',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 20.sp,
                      color: Colors.black,

                    ),
                    maxLines: 2,
                    overflow: TextOverflow.clip,
                  ),
                  SizedBox( height: 8.h,),
                  Text(
                    'Home Depot maintains full-year forecast even a ksnkgkgnklsdng',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 16.sp,
                      color: Colors.grey,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                ],
              ),
            ),
          ),

        ],
      ),
    );
  }
}
