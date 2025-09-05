import 'package:coinboxtest/constants/colors.dart';
import 'package:coinboxtest/core/utils/currency_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AmountInputField extends StatelessWidget {
  const AmountInputField({
    super.key,
    required this.controller,
    required this.isReadOnly,
  });

  final TextEditingController controller;
  final bool isReadOnly;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: lightGrey,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        inputFormatters: [CurrencyFormatter.amountFormatter],
        controller: controller,
        readOnly: isReadOnly,
        textAlign: TextAlign.right,
        style: TextStyle(
          fontSize: 24.sp,
          fontWeight: FontWeight.bold,
          color: primaryColor,
        ),
        decoration: const InputDecoration(
          isDense: false,
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
        keyboardType: TextInputType.number,
      ),
    );
  }
}
