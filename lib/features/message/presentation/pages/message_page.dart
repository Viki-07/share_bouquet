import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sharebouquet/core/constants/app_colors.dart';
import 'package:sharebouquet/features/message/presentation/widgets/text_message_widget.dart';
import 'package:sharebouquet/features/message/presentation/widgets/voice_note_widget.dart';
import 'package:sharebouquet/features/message/presentation/widgets/handwritten_note_widget.dart';
import 'package:sharebouquet/features/share/presentation/pages/share_page.dart';

class MessagePage extends StatefulWidget {
  const MessagePage({super.key});

  @override
  State<MessagePage> createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String? textMessage;
  String? voiceNotePath;
  String? handwrittenNotePath;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Personal Message'),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primaryPink,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primaryPink,
          indicatorWeight: 3,
          tabs: const [
            Tab(icon: Icon(Icons.text_fields), text: 'Text'),
            Tab(icon: Icon(Icons.mic), text: 'Voice'),
            Tab(icon: Icon(Icons.draw), text: 'Drawing'),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                TextMessageWidget(
                  initialMessage: textMessage,
                  onMessageChanged: (message) {
                    setState(() {
                      textMessage = message;
                    });
                  },
                ),
                VoiceNoteWidget(
                  voiceNotePath: voiceNotePath,
                  onVoiceNoteChanged: (path) {
                    setState(() {
                      voiceNotePath = path;
                    });
                  },
                ),
                HandwrittenNoteWidget(
                  handwrittenNotePath: handwrittenNotePath,
                  onHandwrittenNoteChanged: (path) {
                    setState(() {
                      handwrittenNotePath = path;
                    });
                  },
                ),
              ],
            ),
          ),
          _buildBottomBar(),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    final hasAnyMessage =
        textMessage != null ||
        voiceNotePath != null ||
        handwrittenNotePath != null;

    return Container(
      padding: EdgeInsets.all(20.w),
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
        mainAxisSize: MainAxisSize.min,
        children: [
          if (hasAnyMessage)
            Container(
              padding: EdgeInsets.all(12.w),
              margin: EdgeInsets.only(bottom: 12.h),
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: AppColors.success, width: 1),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle,
                    color: AppColors.success,
                    size: 20.sp,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      'Message added! Ready to share.',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.success,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.backgroundLight,
                    foregroundColor: AppColors.textPrimary,
                  ),
                  child: const Text('Back to Bouquet'),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SharePage(
                          textMessage: textMessage,
                          voiceNotePath: voiceNotePath,
                          handwrittenNotePath: handwrittenNotePath,
                        ),
                      ),
                    );
                  },
                  child: const Text('Next: Share'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
