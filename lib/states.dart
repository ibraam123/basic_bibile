import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget buildLoadingState() {
  return const Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircularProgressIndicator(color: Colors.white),
        SizedBox(height: 16),
        Text(
          'Loading Bible chapter...',
          style: TextStyle(color: Colors.white70),
        ),
      ],
    ),
  );
}

Widget buildEmptyState() {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.book,
          color: Colors.white54,
          size: 48.sp,
        ),
        SizedBox(height: 16.h),
        Text(
          'No verses available',
          style: TextStyle(
            color: Colors.white70,
            fontSize: 18.sp,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          'Try refreshing or select a different chapter',
          style: TextStyle(
            color: Colors.white54,
            fontSize: 14.sp,
          ),
        ),
      ],
    ),
  );
}

