import 'package:basic_bibile/controllers/bible_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../widgets/book_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static const routeName = "/home";
  static final BibleController controller = Get.find<BibleController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("Bible App" , style: TextStyle(color: Colors.white , fontSize: 20.sp , fontWeight: FontWeight.bold )),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 70.h,
        centerTitle: true,
      ),
      body: Obx(
        () => controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: controller.bibleBooks.length,
                itemBuilder: (context, index) {
                  final book = controller.bibleBooks[index];
                  return BookCard(book: book  , chapterCount: controller.bibleChapterCounts[index]);
                },
              ),
      ),
    );
  }
}
