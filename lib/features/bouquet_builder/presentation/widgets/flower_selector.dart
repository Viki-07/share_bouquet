import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sharebouquet/core/constants/app_colors.dart';
import 'package:sharebouquet/core/constants/app_constants.dart';

class FlowerSelector extends StatefulWidget {
  final Function(String type, String color) onFlowerSelected;

  const FlowerSelector({super.key, required this.onFlowerSelected});

  @override
  State<FlowerSelector> createState() => _FlowerSelectorState();
}

class _FlowerSelectorState extends State<FlowerSelector> {
  String? selectedFlowerType;
  String? selectedColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '🌸 Select Flower Type',
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12.h),
          SizedBox(
            height: 80.h,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: AppConstants.flowerTypes.length,
              itemBuilder: (context, index) {
                final flowerType = AppConstants.flowerTypes[index];
                final isSelected = selectedFlowerType == flowerType;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedFlowerType = flowerType;
                    });
                    _checkAndAddFlower();
                  },
                  child: Container(
                    width: 70.w,
                    margin: EdgeInsets.only(right: 12.w),
                    decoration: BoxDecoration(
                      gradient: isSelected
                          ? LinearGradient(colors: AppColors.romanticGradient)
                          : null,
                      color: isSelected ? null : AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primaryPink
                            : AppColors.divider,
                        width: 2,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: AppColors.primaryPink.withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ]
                          : null,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _getFlowerEmoji(flowerType),
                          style: TextStyle(fontSize: 32.sp),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          flowerType,
                          style: TextStyle(
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? AppColors.textWhite
                                : AppColors.textPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 20.h),
          Text(
            '🎨 Select Color',
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12.h),
          Wrap(
            spacing: 12.w,
            runSpacing: 12.h,
            children: AppConstants.flowerColors.map((color) {
              final isSelected = selectedColor == color;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedColor = color;
                  });
                  _checkAndAddFlower();
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    gradient: isSelected
                        ? LinearGradient(colors: AppColors.romanticGradient)
                        : null,
                    color: isSelected
                        ? null
                        : _getColorValue(color).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primaryPink
                          : _getColorValue(color),
                      width: 2,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 16.w,
                        height: 16.h,
                        decoration: BoxDecoration(
                          color: _getColorValue(color),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.textWhite,
                            width: 2,
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        color,
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? AppColors.textWhite
                              : AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  String _getFlowerEmoji(String type) {
    switch (type) {
      case 'Rose':
        return '🌹';
      case 'Lily':
        return '🌺';
      case 'Sunflower':
        return '🌻';
      case 'Tulip':
        return '🌷';
      case 'Orchid':
        return '🪷';
      case 'Carnation':
        return '🌸';
      case 'Daisy':
        return '🌼';
      case 'Hydrangea':
        return '💮';
      default:
        return '🌸';
    }
  }

  Color _getColorValue(String colorName) {
    switch (colorName) {
      case 'Red':
        return AppColors.roseRed;
      case 'Pink':
        return AppColors.rosePink;
      case 'White':
        return AppColors.roseWhite;
      case 'Yellow':
        return AppColors.sunflowerYellow;
      case 'Purple':
        return AppColors.tulipPurple;
      case 'Orange':
        return AppColors.lilyOrange;
      case 'Blue':
        return Colors.blue;
      case 'Mixed':
        return AppColors.primaryPink;
      default:
        return AppColors.primaryPink;
    }
  }

  void _checkAndAddFlower() {
    if (selectedFlowerType != null && selectedColor != null) {
      widget.onFlowerSelected(selectedFlowerType!, selectedColor!);
      // Reset selection for next flower
      setState(() {
        selectedFlowerType = null;
        selectedColor = null;
      });
    }
  }
}
