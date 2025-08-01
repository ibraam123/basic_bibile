import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VerseText extends StatelessWidget {
  final String verse;

  const VerseText(this.verse, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.0.h), // Use .h for height
      child: Text(
        verse,
        style: TextStyle(
          color: Colors.white,
          fontSize: 22.sp, // Use .sp for font size
          fontWeight: FontWeight.w600,
          shadows: [
            Shadow(
              blurRadius: 3.0,
              color: Colors.black,
              offset: Offset(1.5, 1.5),
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
