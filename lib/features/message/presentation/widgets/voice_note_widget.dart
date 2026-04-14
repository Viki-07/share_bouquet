import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sharebouquet/core/constants/app_colors.dart';
import 'package:sharebouquet/core/constants/app_constants.dart';

class VoiceNoteWidget extends StatefulWidget {
  final String? voiceNotePath;
  final Function(String?) onVoiceNoteChanged;

  const VoiceNoteWidget({
    super.key,
    this.voiceNotePath,
    required this.onVoiceNoteChanged,
  });

  @override
  State<VoiceNoteWidget> createState() => _VoiceNoteWidgetState();
}

class _VoiceNoteWidgetState extends State<VoiceNoteWidget> {
  bool _isRecording = false;
  int _recordingSeconds = 0;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(24.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: AppColors.oceanGradient),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.oceanGradient[0].withOpacity(0.4),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Icon(
                _isRecording ? Icons.stop : Icons.mic,
                size: 80.sp,
                color: AppColors.textWhite,
              ),
            ),
            SizedBox(height: 32.h),
            Text(
              _isRecording
                  ? 'Recording... $_recordingSeconds/${AppConstants.maxVoiceRecordingSeconds}s'
                  : widget.voiceNotePath != null
                  ? 'Voice note recorded!'
                  : 'Tap to record',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: _isRecording ? AppColors.error : AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              _isRecording
                  ? 'Tap the mic to stop recording'
                  : 'Record a voice message up to ${AppConstants.maxVoiceRecordingSeconds} seconds',
              style: TextStyle(fontSize: 14.sp, color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 40.h),
            if (!_isRecording && widget.voiceNotePath == null)
              ElevatedButton.icon(
                onPressed: _startRecording,
                icon: const Icon(Icons.mic),
                label: const Text('Start Recording'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: 32.w,
                    vertical: 16.h,
                  ),
                ),
              ),
            if (_isRecording)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: _stopRecording,
                    icon: const Icon(Icons.stop),
                    label: const Text('Stop'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.error,
                    ),
                  ),
                  SizedBox(width: 16.w),
                  ElevatedButton.icon(
                    onPressed: _cancelRecording,
                    icon: const Icon(Icons.cancel),
                    label: const Text('Cancel'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            if (!_isRecording && widget.voiceNotePath != null)
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          // TODO: Implement play functionality
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Playing voice note...'),
                            ),
                          );
                        },
                        icon: const Icon(Icons.play_arrow),
                        label: const Text('Play'),
                      ),
                      SizedBox(width: 16.w),
                      ElevatedButton.icon(
                        onPressed: _deleteRecording,
                        icon: const Icon(Icons.delete),
                        label: const Text('Delete'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.error,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  void _startRecording() {
    setState(() {
      _isRecording = true;
      _recordingSeconds = 0;
    });

    // TODO: Implement actual audio recording
    // For now, just simulate recording with a timer
    _simulateRecording();
  }

  void _stopRecording() {
    setState(() {
      _isRecording = false;
    });

    // TODO: Save the actual recording
    widget.onVoiceNoteChanged(
      'voice_note_${DateTime.now().millisecondsSinceEpoch}.m4a',
    );

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Voice note saved!')));
  }

  void _cancelRecording() {
    setState(() {
      _isRecording = false;
      _recordingSeconds = 0;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Recording cancelled')));
  }

  void _deleteRecording() {
    widget.onVoiceNoteChanged(null);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Voice note deleted')));
  }

  void _simulateRecording() {
    if (!_isRecording) return;

    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && _isRecording) {
        setState(() {
          _recordingSeconds++;
        });

        if (_recordingSeconds >= AppConstants.maxVoiceRecordingSeconds) {
          _stopRecording();
        } else {
          _simulateRecording();
        }
      }
    });
  }
}
