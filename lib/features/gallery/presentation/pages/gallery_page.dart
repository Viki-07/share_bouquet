import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sharebouquet/core/constants/app_colors.dart';

class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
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
        title: const Text('My Gallery'),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primaryPink,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primaryPink,
          indicatorWeight: 3,
          tabs: const [
            Tab(icon: Icon(Icons.send), text: 'Sent'),
            Tab(icon: Icon(Icons.inbox), text: 'Received'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildSentBouquets(), _buildReceivedBouquets()],
      ),
    );
  }

  Widget _buildSentBouquets() {
    // TODO: Load from storage
    final sentBouquets = <Map<String, dynamic>>[];

    if (sentBouquets.isEmpty) {
      return _buildEmptyState(
        icon: Icons.send,
        title: 'No Sent Bouquets',
        message: 'Create and share your first bouquet!',
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(16.w),
      itemCount: sentBouquets.length,
      itemBuilder: (context, index) {
        return _buildBouquetCard(sentBouquets[index]);
      },
    );
  }

  Widget _buildReceivedBouquets() {
    // TODO: Load from storage
    final receivedBouquets = <Map<String, dynamic>>[];

    if (receivedBouquets.isEmpty) {
      return _buildEmptyState(
        icon: Icons.inbox,
        title: 'No Received Bouquets',
        message: 'You haven\'t received any bouquets yet.',
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(16.w),
      itemCount: receivedBouquets.length,
      itemBuilder: (context, index) {
        return _buildBouquetCard(receivedBouquets[index]);
      },
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String message,
  }) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(32.w),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: AppColors.lavenderDreamGradient
                    .map((c) => c.withOpacity(0.2))
                    .toList(),
              ),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 80.sp, color: AppColors.textLight),
          ),
          SizedBox(height: 24.h),
          Text(
            title,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            message,
            style: TextStyle(fontSize: 14.sp, color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildBouquetCard(Map<String, dynamic> bouquet) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16.r),
          onTap: () {
            // TODO: Open bouquet details
          },
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              children: [
                Container(
                  width: 80.w,
                  height: 80.h,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: AppColors.romanticGradient,
                    ),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Center(
                    child: Text('💐', style: TextStyle(fontSize: 40.sp)),
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bouquet['theme'] ?? 'Romantic Bouquet',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        'To: ${bouquet['recipient'] ?? 'Unknown'}',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        bouquet['date'] ?? 'Today',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.textLight,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: AppColors.textLight,
                  size: 16.sp,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
