import 'package:coinboxtest/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 20.w,
      width: 20.w,
      child: CircularProgressIndicator(
        strokeWidth: 5.w,
        valueColor: AlwaysStoppedAnimation<Color>(white),
      ),
    );
  }
}
