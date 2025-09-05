import 'package:coinboxtest/constants/constants.dart';
import 'package:coinboxtest/main.dart';
import 'package:coinboxtest/screen/widgets/animated_toast_widget.dart';
import 'package:flutter/material.dart';
import 'dart:ui';


enum ToastType { success, error, info, warning }

class ToastService {
  static final ToastService _instance = ToastService._internal();
  factory ToastService() => _instance;
  ToastService._internal();

  OverlayEntry? _overlayEntry;

  void showToast(
    String message, {
    ToastType type = ToastType.success,
    Duration duration = const Duration(seconds: 3),
    bool showProgressBar = true,
    bool isDismissible = true,
    bool useBlurBackdrop = false,
    ToastPosition position = ToastPosition.top,
  }) {
    _removeToast();

    final overlay = navigatorKey.currentState?.overlay;
    if (overlay == null) return;

    final Map<ToastType, ToastConfig> toastConfigs = {
      ToastType.success: ToastConfig(
        backgroundColor: const Color(0xFF10B981),
        icon: Icons.check_circle_rounded,
        accentColor: Colors.white,
        shadowColor: const Color(0xFF10B981).withOpacity(0.3),
      ),
      ToastType.error: ToastConfig(
        backgroundColor: const Color(0xFFEF4444), 
        icon: Icons.error_rounded,
        accentColor: Colors.white,
        shadowColor: const Color(0xFFEF4444).withOpacity(0.3),
      ),
      ToastType.info: ToastConfig(
        backgroundColor: primaryColor,
        icon: Icons.info_rounded,
        accentColor: Colors.white,
        shadowColor: primaryColor.withOpacity(0.3),
      ),
      ToastType.warning: ToastConfig(
        backgroundColor: const Color(0xFFF59E0B),
        icon: Icons.warning_rounded,
        accentColor: Colors.white,
        shadowColor: const Color(0xFFF59E0B).withOpacity(0.3),
      ),
    };

    final config = toastConfigs[type]!;

    _overlayEntry = OverlayEntry(
      builder:
          (context) => Stack(
            children: [
              if (useBlurBackdrop)
                Positioned.fill(
                  child: GestureDetector(
                    onTap: isDismissible ? _removeToast : null,
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 2.0, sigmaY: 2.0),
                      child: Container(color: Colors.black.withOpacity(0.1)),
                    ),
                  ),
                ),

              _buildPositionedToast(
                context: context,
                position: position,
                child: Material(
                  color: Colors.transparent,
                  child: AnimatedToastWidget(
                    message: message,
                    config: config,
                    duration: duration,
                    showProgressBar: showProgressBar,
                    isDismissible: isDismissible,
                    onDismiss: _removeToast,
                  ),
                ),
              ),
            ],
          ),
    );

    overlay.insert(_overlayEntry!);
  }

  Widget _buildPositionedToast({
    required BuildContext context,
    required ToastPosition position,
    required Widget child,
  }) {
    final mediaQuery = MediaQuery.of(context);

    switch (position) {
      case ToastPosition.top:
        return Positioned(
          top: mediaQuery.padding.top + 16,
          left: 16,
          right: 16,
          child: child,
        );
      case ToastPosition.center:
        return Positioned(
          top: mediaQuery.size.height * 0.4,
          left: 16,
          right: 16,
          child: child,
        );
      case ToastPosition.bottom:
        return Positioned(
          bottom: mediaQuery.padding.bottom + 80,
          left: 16,
          right: 16,
          child: child,
        );
    }
  }

  void _removeToast() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  // Convenience methods for different toast types
  void showSuccess(String message, {Duration? duration}) {
    showToast(
      message,
      type: ToastType.success,
      duration: duration ?? const Duration(seconds: 3),
    );
  }

  void showError(String message, {Duration? duration}) {
    showToast(
      message,
      type: ToastType.error,
      duration: duration ?? const Duration(seconds: 4),
    );
  }

  void showInfo(String message, {Duration? duration}) {
    showToast(
      message,
      type: ToastType.info,
      duration: duration ?? const Duration(seconds: 3),
    );
  }

  void showWarning(String message, {Duration? duration}) {
    showToast(
      message,
      type: ToastType.warning,
      duration: duration ?? const Duration(seconds: 3),
    );
  }

  // Show loading toast that persists until manually dismissed
  void showLoading(String message) {
    showToast(
      message,
      type: ToastType.info,
      duration: const Duration(days: 1),
      showProgressBar: false,
      isDismissible: false,
    );
  }

  void hideLoading() {
    _removeToast();
  }
}

enum ToastPosition { top, center, bottom }

class ToastConfig {
  final Color backgroundColor;
  final IconData icon;
  final Color accentColor;
  final Color shadowColor;

  ToastConfig({
    required this.backgroundColor,
    required this.icon,
    required this.accentColor,
    required this.shadowColor,
  });
}

