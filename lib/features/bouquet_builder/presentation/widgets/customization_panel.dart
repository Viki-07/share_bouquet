import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sharebouquet/core/constants/app_colors.dart';
import 'package:sharebouquet/core/constants/app_constants.dart';

class CustomizationPanel extends StatelessWidget {
  final String wrappingStyle;
  final String ribbonType;
  final String theme;
  final String animationType;
  final String? musicFile;
  final Function(String) onWrappingChanged;
  final Function(String) onRibbonChanged;
  final Function(String) onThemeChanged;
  final Function(String) onAnimationChanged;
  final Function(String?) onMusicChanged;

  const CustomizationPanel({
    super.key,
    required this.wrappingStyle,
    required this.ribbonType,
    required this.theme,
    required this.animationType,
    this.musicFile,
    required this.onWrappingChanged,
    required this.onRibbonChanged,
    required this.onThemeChanged,
    required this.onAnimationChanged,
    required this.onMusicChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSection(
            '📦 Wrapping Style',
            wrappingStyle,
            AppConstants.wrappingStyles,
            onWrappingChanged,
          ),
          SizedBox(height: 20.h),
          _buildSection(
            '🎀 Ribbon Type',
            ribbonType,
            AppConstants.ribbonTypes,
            onRibbonChanged,
          ),
          SizedBox(height: 20.h),
          _buildSection(
            '💝 Theme',
            theme,
            AppConstants.bouquetThemes,
            onThemeChanged,
          ),
          SizedBox(height: 20.h),
          _buildSection(
            '✨ Animation',
            animationType,
            AppConstants.animationTypes,
            onAnimationChanged,
          ),
          SizedBox(height: 20.h),
          _buildMusicSection(),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }

  Widget _buildSection(
    String title,
    String currentValue,
    List<String> options,
    Function(String) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColors.primaryPink, width: 1.5),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: currentValue,
              isExpanded: true,
              icon: Icon(Icons.arrow_drop_down, color: AppColors.primaryPink),
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
              ),
              items: options.map((option) {
                return DropdownMenuItem(value: option, child: Text(option));
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  onChanged(value);
                }
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMusicSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '🎵 Background Music',
          style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8.h),
        ...AppConstants.musicOptions.map((music) {
          final isSelected =
              musicFile == music['file'] ||
              (musicFile == null && music['name'] == 'None');

          return GestureDetector(
            onTap: () {
              onMusicChanged(music['file']!.isEmpty ? null : music['file']);
            },
            child: Container(
              margin: EdgeInsets.only(bottom: 8.h),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              decoration: BoxDecoration(
                gradient: isSelected
                    ? LinearGradient(colors: AppColors.romanticGradient)
                    : null,
                color: isSelected ? null : AppColors.cardBackground,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: isSelected ? AppColors.primaryPink : AppColors.divider,
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    music['name'] == 'None'
                        ? Icons.music_off
                        : Icons.music_note,
                    color: isSelected
                        ? AppColors.textWhite
                        : AppColors.primaryPink,
                    size: 20.sp,
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      music['name']!,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: isSelected
                            ? AppColors.textWhite
                            : AppColors.textPrimary,
                      ),
                    ),
                  ),
                  if (isSelected)
                    Icon(
                      Icons.check_circle,
                      color: AppColors.textWhite,
                      size: 20.sp,
                    ),
                ],
              ),
            ),
          );
        }).toList(),
      ],
    );
  }
}
