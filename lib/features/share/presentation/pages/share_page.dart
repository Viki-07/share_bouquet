import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sharebouquet/core/constants/app_colors.dart';
import 'package:table_calendar/table_calendar.dart';

class SharePage extends StatefulWidget {
  final String? textMessage;
  final String? voiceNotePath;
  final String? handwrittenNotePath;

  const SharePage({
    super.key,
    this.textMessage,
    this.voiceNotePath,
    this.handwrittenNotePath,
  });

  @override
  State<SharePage> createState() => _SharePageState();
}

class _SharePageState extends State<SharePage> {
  DateTime? _scheduledDate;
  String _shareLink = '';

  @override
  void initState() {
    super.initState();
    _generateShareLink();
  }

  void _generateShareLink() {
    // TODO: Generate actual share link from backend
    final bouquetId = DateTime.now().millisecondsSinceEpoch.toString();
    _shareLink = 'https://sharebouquet.com/view/$bouquetId';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Share Your Bouquet')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildSuccessCard(),
            SizedBox(height: 24.h),
            _buildScheduleSection(),
            SizedBox(height: 24.h),
            _buildShareOptions(),
            SizedBox(height: 24.h),
            _buildQRCodeSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessCard() {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: AppColors.lavenderDreamGradient),
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryPink.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Text('🎉', style: TextStyle(fontSize: 64.sp)),
          SizedBox(height: 16.h),
          Text(
            'Your Bouquet is Ready!',
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textWhite,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8.h),
          Text(
            'Choose how you\'d like to share it',
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.textWhite.withOpacity(0.9),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleSection() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.schedule, color: AppColors.primaryPink, size: 24.sp),
              SizedBox(width: 12.w),
              Text(
                'Schedule Delivery',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          if (_scheduledDate != null)
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: AppColors.success),
              ),
              child: Row(
                children: [
                  Icon(Icons.check_circle, color: AppColors.success),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      'Scheduled for: ${_formatDate(_scheduledDate!)}',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.success,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _scheduledDate = null;
                      });
                    },
                    icon: const Icon(Icons.close),
                    color: AppColors.success,
                  ),
                ],
              ),
            )
          else
            ElevatedButton.icon(
              onPressed: _showCalendar,
              icon: const Icon(Icons.calendar_today),
              label: const Text('Pick Date & Time'),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 48.h),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildShareOptions() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '📤 Share Options',
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16.h),
          _buildShareButton(
            icon: Icons.link,
            label: 'Copy Link',
            gradient: AppColors.oceanGradient,
            onTap: _copyLink,
          ),
          SizedBox(height: 12.h),
          _buildShareButton(
            icon: Icons.share,
            label: 'Share via...',
            gradient: AppColors.romanticGradient,
            onTap: _shareVia,
          ),
          SizedBox(height: 12.h),
          _buildShareButton(
            icon: Icons.email,
            label: 'Send via Email',
            gradient: AppColors.springGradient,
            onTap: _sendEmail,
          ),
        ],
      ),
    );
  }

  Widget _buildShareButton({
    required IconData icon,
    required String label,
    required List<Color> gradient,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: gradient),
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: gradient[0].withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.textWhite, size: 24.sp),
            SizedBox(width: 16.w),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textWhite,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: AppColors.textWhite,
              size: 16.sp,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQRCodeSection() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            '📱 Share with QR Code',
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16.h),
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: AppColors.textWhite,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: QrImageView(
              data: _shareLink,
              version: QrVersions.auto,
              size: 200.w,
              backgroundColor: AppColors.textWhite,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'Scan to view bouquet',
            style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }

  void _showCalendar() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(32.r),
            topRight: Radius.circular(32.r),
          ),
        ),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.symmetric(vertical: 12.h),
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColors.divider,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            Expanded(
              child: TableCalendar(
                firstDay: DateTime.now(),
                lastDay: DateTime.now().add(const Duration(days: 365)),
                focusedDay: _scheduledDate ?? DateTime.now(),
                selectedDayPredicate: (day) => isSameDay(_scheduledDate, day),
                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    _scheduledDate = selectedDay;
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Scheduled for ${_formatDate(selectedDay)}',
                      ),
                    ),
                  );
                },
                calendarStyle: CalendarStyle(
                  selectedDecoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: AppColors.romanticGradient,
                    ),
                    shape: BoxShape.circle,
                  ),
                  todayDecoration: BoxDecoration(
                    color: AppColors.primaryPink.withOpacity(0.3),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void _copyLink() {
    // TODO: Implement actual copy to clipboard
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Link copied: $_shareLink'),
        action: SnackBarAction(label: 'OK', onPressed: () {}),
      ),
    );
  }

  void _shareVia() {
    Share.share(
      'I created a beautiful bouquet for you! 💐\n\nView it here: $_shareLink',
      subject: 'Check out this bouquet!',
    );
  }

  void _sendEmail() {
    // TODO: Implement email sharing with url_launcher
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Opening email app...')));
  }
}
