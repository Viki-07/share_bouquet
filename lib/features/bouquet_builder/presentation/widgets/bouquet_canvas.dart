import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sharebouquet/core/constants/app_colors.dart';
import 'package:sharebouquet/data/models/flower_model.dart';
import 'package:sharebouquet/features/bouquet_builder/presentation/cubit/bouquet_builder_cubit.dart';

class BouquetCanvas extends StatelessWidget {
  final List<dynamic> flowers;
  final String wrappingStyle;
  final String ribbonType;
  final List<String> stickers;

  const BouquetCanvas({
    super.key,
    required this.flowers,
    required this.wrappingStyle,
    required this.ribbonType,
    required this.stickers,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background with wrapping style
        _buildBackground(),

        // Flowers
        ...flowers.map((flower) {
          if (flower is FlowerModel) {
            return _buildDraggableFlower(context, flower);
          }
          return const SizedBox.shrink();
        }).toList(),

        // Ribbon decoration
        if (ribbonType != 'None')
          Positioned(bottom: 30.h, left: 0, right: 0, child: _buildRibbon()),

        // Stickers
        ...stickers.asMap().entries.map((entry) {
          return Positioned(
            top: 20.h + (entry.key * 40.h),
            right: 20.w,
            child: Text(entry.value, style: TextStyle(fontSize: 32.sp)),
          );
        }).toList(),

        // Helper text if empty
        if (flowers.isEmpty)
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.touch_app, size: 64.sp, color: AppColors.textLight),
                SizedBox(height: 16.h),
                Text(
                  'Tap "Add Flowers" to start\ncreating your bouquet',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildBackground() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.backgroundLight, AppColors.lilyWhite],
        ),
      ),
      child: CustomPaint(
        painter: WrappingPainter(wrappingStyle),
        child: Container(),
      ),
    );
  }

  Widget _buildDraggableFlower(BuildContext context, FlowerModel flower) {
    return Positioned(
      left: flower.x,
      top: flower.y,
      child: Draggable(
        feedback: Transform.rotate(
          angle: flower.rotation,
          child: Transform.scale(
            scale: flower.scale,
            child: Opacity(opacity: 0.8, child: _buildFlowerWidget(flower)),
          ),
        ),
        childWhenDragging: const SizedBox.shrink(),
        onDragEnd: (details) {
          context.read<BouquetBuilderCubit>().updateFlowerPosition(
            flower.id,
            details.offset.dx,
            details.offset.dy,
          );
        },
        child: GestureDetector(
          onLongPress: () {
            _showFlowerOptions(context, flower);
          },
          child: Transform.rotate(
            angle: flower.rotation,
            child: Transform.scale(
              scale: flower.scale,
              child: _buildFlowerWidget(flower),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFlowerWidget(FlowerModel flower) {
    return Container(
      width: 60.w,
      height: 60.h,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Flower representation
          Text(_getFlowerEmoji(flower.type), style: TextStyle(fontSize: 48.sp)),
          // Color overlay (simple representation)
          if (flower.color != 'Mixed')
            Container(
              width: 50.w,
              height: 50.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _getColorFromName(flower.color).withOpacity(0.3),
              ),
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

  Color _getColorFromName(String colorName) {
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
      default:
        return AppColors.primaryPink;
    }
  }

  Widget _buildRibbon() {
    return Center(
      child: Container(
        width: 200.w,
        height: 40.h,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: AppColors.romanticGradient),
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Center(
          child: Text(
            ribbonType,
            style: TextStyle(
              color: AppColors.textWhite,
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  void _showFlowerOptions(BuildContext context, FlowerModel flower) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(32.r),
            topRight: Radius.circular(32.r),
          ),
        ),
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Flower Options',
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20.h),
            ListTile(
              leading: const Icon(
                Icons.rotate_right,
                color: AppColors.primaryPink,
              ),
              title: const Text('Rotate'),
              onTap: () {
                context.read<BouquetBuilderCubit>().updateFlowerRotation(
                  flower.id,
                  (flower.rotation + 0.5) % 6.28,
                );
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.zoom_in, color: AppColors.primaryPink),
              title: const Text('Make Larger'),
              onTap: () {
                context.read<BouquetBuilderCubit>().updateFlowerScale(
                  flower.id,
                  (flower.scale + 0.2).clamp(0.5, 2.0),
                );
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.zoom_out, color: AppColors.primaryPink),
              title: const Text('Make Smaller'),
              onTap: () {
                context.read<BouquetBuilderCubit>().updateFlowerScale(
                  flower.id,
                  (flower.scale - 0.2).clamp(0.5, 2.0),
                );
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: AppColors.error),
              title: const Text('Remove'),
              onTap: () {
                context.read<BouquetBuilderCubit>().removeFlower(flower.id);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class WrappingPainter extends CustomPainter {
  final String wrappingStyle;

  WrappingPainter(this.wrappingStyle);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = AppColors.textLight;

    // Draw wrapping pattern based on style
    if (wrappingStyle.contains('Paper') || wrappingStyle.contains('Kraft')) {
      _drawPaperPattern(canvas, size, paint);
    } else if (wrappingStyle.contains('Cellophane')) {
      _drawCellophanePattern(canvas, size, paint);
    }
  }

  void _drawPaperPattern(Canvas canvas, Size size, Paint paint) {
    for (double i = 0; i < size.width; i += 20) {
      final path = Path()
        ..moveTo(i, 0)
        ..lineTo(i + 10, size.height);
      canvas.drawPath(path, paint);
    }
  }

  void _drawCellophanePattern(Canvas canvas, Size size, Paint paint) {
    paint.color = AppColors.textLight.withOpacity(0.1);
    for (double i = 0; i < size.width; i += 40) {
      for (double j = 0; j < size.height; j += 40) {
        canvas.drawCircle(Offset(i, j), 15, paint);
      }
    }
  }

  @override
  bool shouldRepaint(WrappingPainter oldDelegate) =>
      wrappingStyle != oldDelegate.wrappingStyle;
}
