import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:signature/signature.dart';
import 'package:sharebouquet/core/constants/app_colors.dart';

class HandwrittenNoteWidget extends StatefulWidget {
  final String? handwrittenNotePath;
  final Function(String?) onHandwrittenNoteChanged;

  const HandwrittenNoteWidget({
    super.key,
    this.handwrittenNotePath,
    required this.onHandwrittenNoteChanged,
  });

  @override
  State<HandwrittenNoteWidget> createState() => _HandwrittenNoteWidgetState();
}

class _HandwrittenNoteWidgetState extends State<HandwrittenNoteWidget> {
  late SignatureController _controller;
  Color _selectedColor = AppColors.primaryPink;
  double _strokeWidth = 3.0;

  final List<Color> _penColors = [
    AppColors.primaryPink,
    AppColors.textPrimary,
    AppColors.tulipPurple,
    AppColors.sunflowerYellow,
    AppColors.leafGreen,
    AppColors.error,
  ];

  @override
  void initState() {
    super.initState();
    _controller = SignatureController(
      penStrokeWidth: _strokeWidth,
      penColor: _selectedColor,
      exportBackgroundColor: AppColors.lilyWhite,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Drawing Canvas
        Expanded(
          child: Container(
            margin: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: AppColors.lilyWhite,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: AppColors.divider, width: 2),
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadow,
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14.r),
              child: Signature(
                controller: _controller,
                backgroundColor: AppColors.lilyWhite,
              ),
            ),
          ),
        ),

        // Controls
        Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            boxShadow: [
              BoxShadow(
                color: AppColors.shadow,
                blurRadius: 10,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: Column(
            children: [
              // Color Picker
              Row(
                children: [
                  Text(
                    '🎨 Pen Color:',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Row(
                      children: _penColors.map((color) {
                        final isSelected = _selectedColor == color;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedColor = color;
                              _controller = SignatureController(
                                penStrokeWidth: _strokeWidth,
                                penColor: _selectedColor,
                                exportBackgroundColor: AppColors.lilyWhite,
                                points: _controller.points,
                              );
                            });
                          },
                          child: Container(
                            width: 36.w,
                            height: 36.h,
                            margin: EdgeInsets.only(right: 8.w),
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.textPrimary
                                    : Colors.transparent,
                                width: 3,
                              ),
                              boxShadow: isSelected
                                  ? [
                                      BoxShadow(
                                        color: color.withOpacity(0.5),
                                        blurRadius: 8,
                                        spreadRadius: 2,
                                      ),
                                    ]
                                  : null,
                            ),
                            child: isSelected
                                ? Icon(
                                    Icons.check,
                                    color: AppColors.textWhite,
                                    size: 20.sp,
                                  )
                                : null,
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),

              // Stroke Width
              Row(
                children: [
                  Text(
                    '✏️ Size:',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Slider(
                      value: _strokeWidth,
                      min: 1.0,
                      max: 10.0,
                      divisions: 9,
                      activeColor: AppColors.primaryPink,
                      label: _strokeWidth.toInt().toString(),
                      onChanged: (value) {
                        setState(() {
                          _strokeWidth = value;
                          _controller = SignatureController(
                            penStrokeWidth: _strokeWidth,
                            penColor: _selectedColor,
                            exportBackgroundColor: AppColors.lilyWhite,
                            points: _controller.points,
                          );
                        });
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        _controller.clear();
                        widget.onHandwrittenNoteChanged(null);
                      },
                      icon: const Icon(Icons.clear),
                      label: const Text('Clear'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.backgroundLight,
                        foregroundColor: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _controller.isNotEmpty ? _saveDrawing : null,
                      icon: const Icon(Icons.save),
                      label: const Text('Save'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _saveDrawing() async {
    if (_controller.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please draw something first')),
      );
      return;
    }

    try {
      // TODO: Save the image to file
      final imagePath =
          'handwritten_note_${DateTime.now().millisecondsSinceEpoch}.png';
      widget.onHandwrittenNoteChanged(imagePath);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('✅ Handwritten note saved!')),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error saving note: $e')));
    }
  }
}
