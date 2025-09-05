import 'package:coinboxtest/constants/colors.dart';
import 'package:coinboxtest/core/utils/text.dart';
import 'package:coinboxtest/model/currency_model.dart';
import 'package:coinboxtest/screen/widgets/currency_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CurrencySelector extends StatelessWidget {
  const CurrencySelector({
    super.key,
    required this.currency,
    required this.isFromCurrency,
    required this.currentFromCurrency,
    required this.currentToCurrency,
    required this.onCurrencySelected,
  });

  final Currency currency;
  final bool isFromCurrency;
  final Currency currentFromCurrency;
  final Currency currentToCurrency;
  final Function(Currency) onCurrencySelected;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:
          () => showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder:
                (context) => CurrencyBottomSheet(
                  isFromCurrency: isFromCurrency,
                  currentFromCurrency: currentFromCurrency,
                  currentToCurrency: currentToCurrency,
                  onCurrencySelected: onCurrencySelected,
                ),
          ),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 16.r,
              backgroundColor: Colors.transparent,
              child: Text(currency.flag, style: const TextStyle(fontSize: 20)),
            ),
            const SizedBox(width: 8),
            AppText.body(
              currency.code,
              color: primaryColor,
              fontSize: 20.sp,
              fontWeight: FontWeight.w500,
            ),
            const SizedBox(width: 4),
            const Icon(Icons.keyboard_arrow_down, color: primaryColor),
          ],
        ),
      ),
    );
  }
}
