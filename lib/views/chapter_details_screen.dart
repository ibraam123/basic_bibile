import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controllers/bible_controller.dart';
import '../states.dart';

class ChapterDetailsScreen extends StatefulWidget {
  const ChapterDetailsScreen({super.key});
  static const routeName = "/chapter_details";

  @override
  State<ChapterDetailsScreen> createState() => _ChapterDetailsScreenState();
}

class _ChapterDetailsScreenState extends State<ChapterDetailsScreen> {
  final BibleController controller = Get.find<BibleController>();
  String? book;
  int? chapter;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    controller.clearData();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInitialized) {
      // Get arguments safely
      final arguments = ModalRoute.of(context)?.settings.arguments;
      if (arguments is Map<String, dynamic>) {
        book = arguments['book'] as String?;
        chapter = arguments['chapter'] as int?;

        // Schedule the API call for after the build is complete
        if (book != null && chapter != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _initializeChapterData();
          });
        }
      }
      _isInitialized = true;
    }
  }

  void _initializeChapterData() {
    if (book == null || chapter == null) {
      controller.error.value = 'Missing book or chapter information';
      return;
    }

    if (!controller.isValidBookChapter(book!, chapter!)) {
      controller.error.value = 'Invalid book or chapter number';
      return;
    }

    _fetchChapterData(book!, chapter!);
  }

  Future<void> _fetchChapterData(String bookName, int chapterNum) async {
    try {
      await controller.fetchBibleChapter(bookName, chapterNum);
    } catch (e) {
      if (mounted) {
        controller.error.value = 'Failed to load chapter: ${e.toString()}';
      }
    }
  }


  Widget _buildErrorState(String errorMessage) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              color: Colors.red,
              size: 48.sp,
            ),
            SizedBox(height: 16.h),
            Text(
              'Error',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              errorMessage,
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16.sp,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            ElevatedButton(
              onPressed: () {
                if (book != null && chapter != null) {
                  _fetchChapterData(book!, chapter!);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildSuccessState() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header section
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  book ?? 'Unknown Book',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  "Chapter ${chapter ?? 0}",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 16.h),

          // Verses section
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  controller.formatVerse(),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    height: 1.6,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(
          "${book ?? 'Unknown'} ${chapter ?? 0}",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              if (book != null && chapter != null) {
                _fetchChapterData(book!, chapter!);
              }
            },
          ),
        ],
      ),
      body: GetBuilder<BibleController>(
        builder: (controller) {
          // Use GetBuilder instead of Obx to have more control
          return Obx(() {
            if (controller.isLoading.value) {
              return buildLoadingState();
            }

            if (controller.error.value.isNotEmpty) {
              return _buildErrorState("Error: Failed To Get Chapter");
            }

            if (controller.verses.isEmpty) {
              return buildEmptyState();
            }

            return _buildSuccessState();
          });
        },
      ),
    );
  }

  @override
  void dispose() {
    // Optional: Clear data when leaving the screen
    // controller.clearData();
    super.dispose();
  }
}