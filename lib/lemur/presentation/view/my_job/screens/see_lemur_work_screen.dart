// see_lemur_work_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:lawn_lemur/cors/routes/route_names.dart';
import 'package:lawn_lemur/cors/theme/app_colors.dart';
import '../../../viewmodels/my_job/confirm_schedule_job/confirm_schedule_jobs_provider.dart';

class SeeLemurWorkScreen extends StatelessWidget {
  const SeeLemurWorkScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ConfirmScheduleJobsProvider>();

    debugPrint("beforeImageUrl (server): ${provider.beforeImageUrl}");
    debugPrint("afterImageUrl  (server): ${provider.afterImageUrl}");
    debugPrint("beforeImage    (file)  : ${provider.beforeImage?.path}");
    debugPrint("afterImage     (file)  : ${provider.afterImage?.path}");

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'See Lemur work',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12.h),
              Text(
                'Lemur has finished your lawn mowing job.\nYou can now review his work.',
                style: TextStyle(
                  fontSize: 16.sp,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),

              _buildImageSection(
                label: 'Before lawn photo',
                file: provider.beforeImage,
                serverPathOrUrl: provider.beforeImageUrl,
              ),
              SizedBox(height: 24.h),

              _buildImageSection(
                label: 'After lawn photo',
                file: provider.afterImage,
                serverPathOrUrl: provider.afterImageUrl,
              ),

              SizedBox(height: 24.h),
              Text(
                'Confirm if the work is completed. If not, you\ncan report an issue or ask for a refund.',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.textGraySecondary,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),

              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          RouteNames.jobCompleteOldLemurScreen,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.buttonColorBlue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                      ),
                      child: Text(
                        'Job Done',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ——————————————————————————————————————————————————————————————
  // UNIVERSAL IMAGE RENDERER: file → absolute URL → relative URL
  // ——————————————————————————————————————————————————————————————
  Widget _buildImageSection({
    required String label,
    File? file,
    String? serverPathOrUrl,
  }) {
    final imageWidget = _buildUniversalImage(
      file: file,
      serverPathOrUrl: serverPathOrUrl,
    );

    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12.r),
          child: SizedBox(
            width: double.infinity,
            height: 160.h,
            child: imageWidget,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          label,
          style: TextStyle(fontSize: 18.sp, color: AppColors.textSecondary),
        ),
      ],
    );
  }

  Widget _buildUniversalImage({File? file, String? serverPathOrUrl}) {
    if (file != null && file.path.isNotEmpty) {
      return Image.file(
        file,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _placeholder(),
      );
    }

    final cleaned = _cleanPath(serverPathOrUrl);

    if (cleaned != null && cleaned.isNotEmpty) {
      final isAbsolute =
          cleaned.startsWith('http://') || cleaned.startsWith('https://');
      final url =
          isAbsolute
              ? cleaned
              : "${ApiEndpoints.baseUrl}/uploads/images/$cleaned";

      return Image.network(
        url,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loading) {
          if (loading == null) return child;
          return Container(
            color: Colors.grey[300],
            child: const Center(child: CircularProgressIndicator()),
          );
        },
        errorBuilder: (_, __, ___) => _placeholder(),
      );
    }

    return _placeholder();
  }

  String? _cleanPath(String? raw) {
    if (raw == null) return null;
    var s = raw.trim();

    if (s.startsWith('File:')) {
      // Strip "File:" and quotes
      s = s.replaceFirst('File:', '').trim();
      if (s.startsWith("'") && s.endsWith("'")) {
        s = s.substring(1, s.length - 1);
      }
    }

    if (s.startsWith('/data/')) {
      // Create a File and display it
      final f = File(s);
      if (f.existsSync()) {
        return s;
      }
    }

    return s;
  }

  Widget _placeholder() {
    return Container(
      color: Colors.grey[300],
      child: Center(
        child: Text(
          'Image not available',
          style: TextStyle(fontSize: 16.sp, color: AppColors.textGraySecondary),
        ),
      ),
    );
  }
}
