import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_chapter_card.dart';

class ChaptersScreen extends StatelessWidget {
  const ChaptersScreen({super.key});
  static const routeName = "/chapters";

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final String book = args['book'];
    final int chapterCount = args['chapterCount'];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(
          "$book - Chapters",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 70.h,
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 6, // Show 6 columns
            childAspectRatio: 0.9, // Make items square
            crossAxisSpacing: 2.w,
            mainAxisSpacing: 2.h,
          ),
          itemBuilder: (BuildContext context, int index) {
            return CustomChapterCard(index: index , book: book);
          },
          itemCount: chapterCount, // Dynamic number of rows based on chapterCount
        ),
      ),
    );
  }
}
