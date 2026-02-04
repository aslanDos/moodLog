import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_spacing.dart';

class TabToggle extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const TabToggle({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.gray4,
        borderRadius: BorderRadius.circular(AppSizes.radiusRound),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildTab(
            index: 0,
            iconPath: 'assets/icons/diary.svg',
            label: 'Дневник настроения',
          ),
          _buildTab(
            index: 1,
            iconPath: 'assets/icons/statistics.svg',
            label: 'Статистика',
          ),
        ],
      ),
    );
  }

  Widget _buildTab({
    required int index,
    required String iconPath,
    required String label,
  }) {
    final isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () => onChanged(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.m,
          vertical: AppSpacing.s,
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.transparent,
          borderRadius: BorderRadius.circular(AppSizes.radiusRound),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              iconPath,
              width: AppSizes.iconXxs,
              height: AppSizes.iconXxs,
              colorFilter: ColorFilter.mode(
                isSelected ? AppColors.white : AppColors.primaryText,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: AppSpacing.s),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: isSelected ? AppColors.white : AppColors.primaryText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
