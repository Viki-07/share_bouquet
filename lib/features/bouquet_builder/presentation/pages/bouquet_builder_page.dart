import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sharebouquet/core/constants/app_colors.dart';
import 'package:sharebouquet/core/constants/app_constants.dart';
import 'package:sharebouquet/features/bouquet_builder/presentation/cubit/bouquet_builder_cubit.dart';
import 'package:sharebouquet/features/bouquet_builder/presentation/cubit/bouquet_builder_state.dart';
import 'package:sharebouquet/features/bouquet_builder/presentation/widgets/bouquet_canvas.dart';
import 'package:sharebouquet/features/bouquet_builder/presentation/widgets/customization_panel.dart';
import 'package:sharebouquet/features/bouquet_builder/presentation/widgets/flower_selector.dart';
import 'package:sharebouquet/features/message/presentation/pages/message_page.dart';

class BouquetBuilderPage extends StatefulWidget {
  const BouquetBuilderPage({super.key});

  @override
  State<BouquetBuilderPage> createState() => _BouquetBuilderPageState();
}

class _BouquetBuilderPageState extends State<BouquetBuilderPage> {
  bool _showFlowerSelector = false;
  bool _showCustomizationPanel = false;

  @override
  void initState() {
    super.initState();
    context.read<BouquetBuilderCubit>().initializeBouquet();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Your Bouquet'),
        actions: [
          IconButton(
            icon: const Icon(Icons.lightbulb_outline),
            tooltip: 'Smart Suggestions',
            onPressed: _showSmartSuggestions,
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Clear All',
            onPressed: () {
              context.read<BouquetBuilderCubit>().clearBouquet();
            },
          ),
        ],
      ),
      body: BlocBuilder<BouquetBuilderCubit, BouquetBuilderState>(
        builder: (context, state) {
          if (state is BouquetBuilderLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is BouquetBuilderLoaded) {
            return Column(
              children: [
                // Main Canvas Area
                Expanded(
                  flex: 3,
                  child: Container(
                    margin: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(24.r),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.shadow,
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24.r),
                      child: BouquetCanvas(
                        flowers: state.flowers,
                        wrappingStyle: state.wrappingStyle,
                        ribbonType: state.ribbonType,
                        stickers: state.stickers,
                      ),
                    ),
                  ),
                ),

                // Control Panel
                Expanded(
                  flex: 2,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.backgroundLight,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(32.r),
                        topRight: Radius.circular(32.r),
                      ),
                    ),
                    child: Column(
                      children: [
                        // Drag Handle
                        Container(
                          margin: EdgeInsets.symmetric(vertical: 12.h),
                          width: 40.w,
                          height: 4.h,
                          decoration: BoxDecoration(
                            color: AppColors.divider,
                            borderRadius: BorderRadius.circular(2.r),
                          ),
                        ),

                        // Action Buttons
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Row(
                            children: [
                              Expanded(
                                child: _buildActionButton(
                                  icon: Icons.local_florist,
                                  label: 'Add Flowers',
                                  gradient: AppColors.romanticGradient,
                                  onTap: () {
                                    setState(() {
                                      _showFlowerSelector =
                                          !_showFlowerSelector;
                                      _showCustomizationPanel = false;
                                    });
                                  },
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: _buildActionButton(
                                  icon: Icons.palette,
                                  label: 'Customize',
                                  gradient: AppColors.oceanGradient,
                                  onTap: () {
                                    setState(() {
                                      _showCustomizationPanel =
                                          !_showCustomizationPanel;
                                      _showFlowerSelector = false;
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 16.h),

                        // Dynamic Content Area
                        Expanded(
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            child: _buildDynamicContent(state),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }

          return const Center(child: Text('Something went wrong'));
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MessagePage()),
          );
        },
        icon: const Icon(Icons.arrow_forward),
        label: const Text('Next: Add Message'),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required List<Color> gradient,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: gradient),
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: gradient[0].withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.textWhite, size: 20.sp),
            SizedBox(width: 8.w),
            Text(
              label,
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDynamicContent(BouquetBuilderLoaded state) {
    if (_showFlowerSelector) {
      return FlowerSelector(
        key: const ValueKey('flower_selector'),
        onFlowerSelected: (type, color) {
          // Add flower at center position
          context.read<BouquetBuilderCubit>().addFlower(type, color, 150, 200);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('$color $type added! Drag to position it.'),
              duration: const Duration(seconds: 2),
            ),
          );
        },
      );
    } else if (_showCustomizationPanel) {
      return CustomizationPanel(
        key: const ValueKey('customization_panel'),
        wrappingStyle: state.wrappingStyle,
        ribbonType: state.ribbonType,
        theme: state.theme,
        animationType: state.animationType,
        musicFile: state.musicFile,
        onWrappingChanged: (style) {
          context.read<BouquetBuilderCubit>().updateWrappingStyle(style);
        },
        onRibbonChanged: (ribbon) {
          context.read<BouquetBuilderCubit>().updateRibbonType(ribbon);
        },
        onThemeChanged: (theme) {
          context.read<BouquetBuilderCubit>().updateTheme(theme);
        },
        onAnimationChanged: (animation) {
          context.read<BouquetBuilderCubit>().updateAnimationType(animation);
        },
        onMusicChanged: (music) {
          context.read<BouquetBuilderCubit>().updateMusicFile(music);
        },
      );
    } else {
      return _buildInfoPanel(state);
    }
  }

  Widget _buildInfoPanel(BouquetBuilderLoaded state) {
    return Container(
      key: const ValueKey('info_panel'),
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bouquet Info',
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16.h),
          _buildInfoRow(
            Icons.local_florist,
            'Flowers',
            '${state.flowers.length}',
          ),
          _buildInfoRow(Icons.card_giftcard, 'Wrapping', state.wrappingStyle),
          _buildInfoRow(Icons.loop, 'Ribbon', state.ribbonType),
          _buildInfoRow(Icons.favorite, 'Theme', state.theme),
          _buildInfoRow(Icons.animation, 'Animation', state.animationType),
          if (state.musicFile != null)
            _buildInfoRow(Icons.music_note, 'Music', state.musicFile!),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          Icon(icon, size: 20.sp, color: AppColors.primaryPink),
          SizedBox(width: 12.w),
          Text(
            '$label:',
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  void _showSmartSuggestions() {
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '💡 Smart Suggestions',
              style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20.h),
            ...AppConstants.bouquetThemes.map((theme) {
              return ListTile(
                leading: const Icon(
                  Icons.auto_awesome,
                  color: AppColors.primaryPink,
                ),
                title: Text(theme),
                subtitle: Text('Perfect for $theme occasions'),
                onTap: () {
                  context.read<BouquetBuilderCubit>().applySmartSuggestion(
                    theme,
                  );
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$theme theme applied!')),
                  );
                },
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
