import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sharebouquet/core/constants/app_colors.dart';
import 'package:sharebouquet/core/constants/app_constants.dart';

class TextMessageWidget extends StatefulWidget {
  final String? initialMessage;
  final Function(String?) onMessageChanged;

  const TextMessageWidget({
    super.key,
    this.initialMessage,
    required this.onMessageChanged,
  });

  @override
  State<TextMessageWidget> createState() => _TextMessageWidgetState();
}

class _TextMessageWidgetState extends State<TextMessageWidget> {
  late TextEditingController _controller;
  final List<String> _suggestions = [
    '❤️ I love you!',
    '🎉 Happy Birthday!',
    '💝 Thank you so much!',
    '🌹 Thinking of you...',
    '🎊 Congratulations!',
    '💐 You\'re amazing!',
    '✨ Wishing you all the best!',
    '🌸 Have a wonderful day!',
  ];

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialMessage);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: AppColors.lavenderDreamGradient),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: AppColors.textWhite,
                  size: 20.sp,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    'Add a heartfelt message to make your bouquet extra special!',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.textWhite,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            'Your Message',
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12.h),
          TextField(
            controller: _controller,
            maxLines: 8,
            maxLength: AppConstants.maxMessageLength,
            decoration: InputDecoration(
              hintText: 'Write your message here...',
              counterText:
                  '${_controller.text.length}/${AppConstants.maxMessageLength}',
            ),
            onChanged: (value) {
              widget.onMessageChanged(value.isEmpty ? null : value);
              setState(() {}); // Update counter
            },
          ),
          SizedBox(height: 24.h),
          Text(
            '💡 Quick Suggestions',
            style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: _suggestions.map((suggestion) {
              return GestureDetector(
                onTap: () {
                  _controller.text = suggestion;
                  widget.onMessageChanged(suggestion);
                  setState(() {});
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 8.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primaryPink.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(color: AppColors.primaryPink, width: 1),
                  ),
                  child: Text(
                    suggestion,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryPink,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
