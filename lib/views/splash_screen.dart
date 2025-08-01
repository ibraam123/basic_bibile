import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../widgets/custom_verse_text.dart';
import 'home_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  static const routeName = "/splash";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/image4.jpg"), // Make sure this image exists
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween, // Distribute space
            children: [
              // This Spacer will push the verses to the center vertically
              const Spacer(),
              const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  VerseText("Listen to My voice"),
                  VerseText("Clean your heart"), 
                  VerseText("Love one another"),
                  VerseText("Walk in the light"),
                ],
              ),
              // This Spacer will push the button to the bottom
              const Spacer(),
              Padding(
                padding: EdgeInsets.all(20.0.r), // Add padding around the button
                child: ElevatedButton(
                    onPressed: (){
                      Get.offNamed(HomeScreen.routeName);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white, // Button background color
                      foregroundColor: Colors.black, // Text color
                      padding: EdgeInsets.symmetric(horizontal: 50.w, vertical: 15.h), // Button padding
                      textStyle: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30.0.r), // Rounded corners
                      ),
                    ),
                    child: const Text("Start Reading Bible"),
                  ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
