import 'package:flutter/material.dart';
import 'package:food_app/core/constants/app_colors.dart';
import 'package:food_app/core/constants/app_texts.dart';

class ContentButton extends StatefulWidget {
  final String title;
  final VoidCallback? onPressed;
  final bool? isLoading;
  const ContentButton({
    super.key,
    required this.title,
    this.onPressed,
    this.isLoading = false,
  });

  @override
  State<ContentButton> createState() => _ContentButtonState();
}

class _ContentButtonState extends State<ContentButton> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.isLoading == true ? null : widget.onPressed,
      hoverColor: AppColors.primary.withValues(alpha: 50),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(8),
        ),
        child:
            widget.isLoading == true
                ? Container(
                  height: 35,
                  alignment: Alignment.center,
                  child: CircularProgressIndicator(color: AppColors.menuButton),
                )
                : Text(
                  widget.title,
                  textAlign: TextAlign.center,
                  style: AppTexts.regular16.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
      ),
    );
  }
}
