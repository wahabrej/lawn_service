import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/homeowner/presentation/view/my_job/widgets/rebook_request_card.dart';
import 'package:provider/provider.dart';
import '../../../../../cors/theme/app_colors.dart';
import '../../../viewmodels/my_job/pending_jobs/rebook_request_provider.dart';

class RebookRequestsSection extends StatefulWidget {
  const RebookRequestsSection({super.key});

  @override
  _RebookRequestsSectionState createState() => _RebookRequestsSectionState();
}

class _RebookRequestsSectionState extends State<RebookRequestsSection> {
  @override
  void initState() {
    super.initState();
    // Fetch data after the first frame if no data exists and not loading
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final rebookRequestProvider = Provider.of<RebookRequestProvider>(
        context,
        listen: false,
      );
      if (rebookRequestProvider.rebookData == null &&
          !rebookRequestProvider.isLoading) {
        rebookRequestProvider.getRebookPendingAndPayableData('confirmed');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final rebookRequestProvider = Provider.of<RebookRequestProvider>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 24.h),
        Text(
          "Rebook Requests payable",
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 12.h),
        // Handle loading, error, and data states
        if (rebookRequestProvider.isLoading)
          const Center(child: CircularProgressIndicator())
        else if (rebookRequestProvider.errorMessage != null)
          Center(
            child: Column(
              children: [
                Text(
                  rebookRequestProvider.errorMessage!,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8.h),
                ElevatedButton(
                  onPressed:
                      () => rebookRequestProvider
                          .getRebookPendingAndPayableData('confirmed'),
                  child: Text('Retry', style: TextStyle(fontSize: 14.sp)),
                ),
              ],
            ),
          )
        else if (rebookRequestProvider.rebookData == null ||
            rebookRequestProvider.rebookData!.rebooks == null ||
            rebookRequestProvider.rebookData!.rebooks!.isEmpty)
          Center(
            child: Text(
              "No rebook requests available",
              style: TextStyle(color: AppColors.textSecondary, fontSize: 14.sp),
            ),
          )
        else
          ...rebookRequestProvider.rebookData!.rebooks!.map(
            (rebook) => Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: RebookRequestCard(
                name: rebook.workerId?.name ?? 'Unknown Worker',
                location: rebook.serviceId?.address ?? 'Unknown Location',
                lawncoverphoto: rebook.workerId?.avatar ?? 'default-image.jpg',
                price: rebook.price,
                status: rebook.status,
                serViceId: rebook.serviceId?.sId,
                workerId: rebook.workerId?.sId,
              ),
            ),
          ),
      ],
    );
  }
}
