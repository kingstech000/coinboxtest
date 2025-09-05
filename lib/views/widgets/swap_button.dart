import 'package:coinboxtest/constants/constants.dart';
import 'package:coinboxtest/view_model/conversion_view_model/conversion_view_model.dart';
import 'package:coinboxtest/view_model/conversion_view_model/conversion_state.dart';
import 'package:coinboxtest/views/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class SwapButton extends ConsumerWidget {
  const SwapButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final conversionState = ref.watch(conversionViewModel);
    final bool isLoading = conversionState.status == ConversionStatus.loading;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: const BoxDecoration(
          color: darkBlue,
          shape: BoxShape.circle,
        ),
        child: isLoading ? LoadingWidget() : SvgPicture.asset(swapIcon),
      ),
    );
  }
}
