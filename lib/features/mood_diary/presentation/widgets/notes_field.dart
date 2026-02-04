import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_spacing.dart';

class NotesField extends StatelessWidget {
  final TextEditingController controller;
  final String? hintText;

  const NotesField({super.key, required this.controller, this.hintText});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1CB6A1C0),
            offset: Offset(2, 4),
            blurRadius: 10,
          ),
        ],
      ),
      child: TextField(
        autocorrect: false,
        controller: controller,
        maxLines: 4,
        decoration: InputDecoration(
          hintText: hintText ?? 'Введите заметку',
          hintStyle: GoogleFonts.nunito(fontSize: 14, color: AppColors.gray2),
          border: InputBorder.none,
          errorBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          contentPadding: const EdgeInsets.all(AppSpacing.m),
        ),
        style: const TextStyle(fontSize: 14, color: AppColors.primaryText),
      ),
    );
  }
}
