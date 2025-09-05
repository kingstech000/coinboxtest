import 'dart:async';

import 'package:coinboxtest/constants/colors.dart';
import 'package:coinboxtest/core/utils/amount_formatter.dart';
import 'package:coinboxtest/core/utils/currency_formatter.dart';
import 'package:coinboxtest/core/utils/text.dart';
import 'package:coinboxtest/model/currency_model.dart';
import 'package:coinboxtest/screen/widgets/amount_input_field.dart';
import 'package:coinboxtest/screen/widgets/currency_selector.dart';
import 'package:coinboxtest/screen/widgets/swap_button.dart';
import 'package:coinboxtest/controller/conversion/conversion_state.dart';
import 'package:coinboxtest/controller/conversion/conversion_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class CurrencyConverterScreen extends ConsumerStatefulWidget {
  const CurrencyConverterScreen({super.key});

  @override
  ConsumerState<CurrencyConverterScreen> createState() =>
      _CurrencyConverterScreenState();
}

class _CurrencyConverterScreenState
    extends ConsumerState<CurrencyConverterScreen> {
  final TextEditingController _amountController = TextEditingController(
    text: "1.0",
  );
  final TextEditingController _convertedController = TextEditingController();

  Currency _fromCurrency = Currency(
    code: 'SGD',
    name: 'Singapore Dollar',
    country: 'Singapore',
    flag: '🇸🇬',
  );
  Currency _toCurrency = Currency(
    code: 'USD',
    name: 'United States Dollar',
    country: 'United States',
    flag: '🇺🇸',
  );

  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    _amountController.addListener(_onAmountChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _performConversion();
    });
  }

  @override
  void dispose() {
    _amountController.removeListener(_onAmountChanged);
    _amountController.dispose();
    _convertedController.dispose();
    super.dispose();
  }

  void _onAmountChanged() {
    _performConversion();
  }

  void _onCurrencySelected(Currency selectedCurrency, bool isFromCurrency) {
    setState(() {
      if (isFromCurrency) {
        _fromCurrency = selectedCurrency;
      } else {
        _toCurrency = selectedCurrency;
      }
    });

    _debounceTimer?.cancel();
    _performConversion();
  }

  void _onSwapCurrencies() {
    setState(() {
      final temp = _fromCurrency;
      _fromCurrency = _toCurrency;
      _toCurrency = temp;
    });
    _debounceTimer?.cancel();
    _performConversion();
  }

  void _performConversion() async {
    final amount = _amountController.numericValue;
    if (amount <= 0) {
      _convertedController.text = "0.00";
      return;
    }

    final success = await ref
        .read(conversionNotifierProvider.notifier)
        .convert(
          fromCurrency: _fromCurrency,
          toCurrency: _toCurrency,
          amount: amount,
        );

    if (success) {
      final state = ref.read(conversionNotifierProvider);
      _convertedController.text = state.convertedValue.toAmountWithDecimal();
    }
  }

  @override
  Widget build(BuildContext context) {
    final conversionState = ref.watch(conversionNotifierProvider);

    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
        child: ListView(
          children: [
            const SizedBox(height: 40),
            _buildHeader(),
            const SizedBox(height: 40),
            _buildConverterCard(conversionState),
            const SizedBox(height: 32),
            _buildExchangeRateInfo(conversionState),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        AppText.body(
          'Currency Converter',
          color: primaryColor,
          fontWeight: FontWeight.bold,
        ),
        SizedBox(height: 8.h),
        AppText.body(
          'Check live rates, set rate alerts, receive\nnotifications and more.',
          textAlign: TextAlign.center,
          color: textGrey,
          height: 1.5,
        ),
      ],
    );
  }

  Widget _buildConverterCard(ConversionState conversionState) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildCurrencyInput(
            label: 'Amount',
            controller: _amountController,
            currency: _fromCurrency,
            isFromCurrency: true,
            conversionState: conversionState,
          ),
          const SizedBox(height: 24),
          SwapButton(onTap: _onSwapCurrencies),
          const SizedBox(height: 24),
          _buildCurrencyInput(
            label: 'Converted Amount',
            controller: _convertedController,
            currency: _toCurrency,
            isFromCurrency: false,
            isReadOnly: true,
            conversionState: conversionState,
          ),
        ],
      ),
    );
  }

  Widget _buildCurrencyInput({
    required String label,
    required TextEditingController controller,
    required Currency currency,
    required bool isFromCurrency,
    required ConversionState conversionState,
    bool isReadOnly = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.body(
          label,
          color: textGrey,
          fontSize: 16.sp,
          fontWeight: FontWeight.w500,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            CurrencySelector(
              currency: currency,
              isFromCurrency: isFromCurrency,
              currentFromCurrency: _fromCurrency,
              currentToCurrency: _toCurrency,
              onCurrencySelected:
                  (selectedCurrency) =>
                      _onCurrencySelected(selectedCurrency, isFromCurrency),
            ),
            SizedBox(
              width: 130.w,
              child: AmountInputField(
                controller: controller,
                isReadOnly: isReadOnly,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildExchangeRateInfo(ConversionState conversionState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.body(
          'Indicative Exchange Rate',
          color: textGreyLight,
          fontSize: 16.sp,
          fontWeight: FontWeight.w400,
        ),
        const SizedBox(height: 8),
        if (conversionState.status == ConversionStatus.loading) ...[
          Row(
            children: [
              SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(primaryColor),
                ),
              ),
              const SizedBox(width: 8),
              AppText.body(
                'Loading exchange rate...',
                color: textGrey,
                fontSize: 16.sp,
              ),
            ],
          ),
        ] else if (conversionState.exchangeRate > 0) ...[
          AppText.body(
            '1 ${_fromCurrency.code} = ${conversionState.exchangeRate.toStringAsFixed(4)} ${_toCurrency.code}',
            color: const Color(0xFF2E3A59),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ] else ...[
          AppText.body(
            '1 ${_fromCurrency.code} = -- ${_toCurrency.code}',
            color: textGrey,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ],
      ],
    );
  }
}
