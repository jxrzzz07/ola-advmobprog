import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../models/article_model.dart';
import '../widgets/custom_text.dart';

class ArticleDetailScreen extends StatelessWidget {
  final Article article;

  const ArticleDetailScreen({
    super.key,
    required this.article,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: CustomText(
          text: 'Article Details',
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20.w,
            vertical: 20.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Article image placeholder
              Container(
                width: double.infinity,
                height: 220.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: ClipRRect(
                        borderRadius: BorderRadius.circular(12.r),
                        child: Image.asset(
                          article.imagePath,
                          width: double.infinity,
                          height: 220.h,
                          fit: BoxFit.cover,
                        ),
                      ),
              ),

              SizedBox(height: 20.h),

              // Article ID
              CustomText(
                text: 'Article #${article.id}',
                fontSize: 13.sp,
                fontWeight: FontWeight.w500,
              ),

              SizedBox(height: 10.h),

              // Article title
              CustomText(
                text: article.title,
                fontSize: 24.sp,
                fontWeight: FontWeight.w700,
              ),

              SizedBox(height: 16.h),

              // Article body
              CustomText(
                text: article.body,
                fontSize: 15.sp,
                letterSpacing: 0.2,
              ),
            ],
          ),
        ),
      ),
    );
  }
}