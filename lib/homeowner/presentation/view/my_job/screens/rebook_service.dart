import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'package:lawn_lemur/lemur/presentation/view/widgets/primary_button.dart';
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:lawn_lemur/cors/theme/app_colors.dart';
import 'package:lawn_lemur/homeowner/presentation/view/widgets/custom_app_bar.dart';

import '../../../viewmodels/my_job/complete_jobs/complete_all_appointment_jobs_provider.dart';
import '../../../viewmodels/my_job/complete_jobs/mower_create_rebook_provider.dart';

class RebookService extends StatelessWidget {
  const RebookService({super.key});

  @override
  Widget build(BuildContext context) {
    final oneMowerAllServicesProvider = context.watch<CompleteAllAppointmentJobsProvider>();
    final mowerRebookRequest = context.watch<MowerCreateRebookProvider>();
    final services = oneMowerAllServicesProvider.oneMourAllServiceModel?.services ?? [];

    Future.microtask(() {
      if (oneMowerAllServicesProvider.oneMourAllServiceModel == null &&
          !oneMowerAllServicesProvider.isLoading &&
          oneMowerAllServicesProvider.error == null) {
        oneMowerAllServicesProvider.getOneMowerAllServices();
      }
    });

    final args = ModalRoute.of(context)?.settings.arguments as Map?;
   // final String? workerId = args != null ? args['workerId'] as String? : null;

   // final args = ModalRoute.of(context)?.settings.arguments as Map?;
    debugPrint("Arguments passed: $args");

    final String? workerId = args?['workerId'] as String?;


    return Scaffold(
      appBar: CustomAppBar(title: "Rebook Service", showBackButton: true),
      body: oneMowerAllServicesProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : oneMowerAllServicesProvider.error != null
          ? Center(child: Text(oneMowerAllServicesProvider.error!))
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Available Jobs",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 16),
            if (services.isEmpty)
              const Center(child: Text('No services available')),
            ...services.map((service) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    border: Border.all(
                      color: AppColors.borderGray,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.05),
                        blurRadius: 5,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ClipRRect(
                          //   borderRadius: BorderRadius.circular(8),
                          //   child: service.lawncoverphoto != null
                          //       ? Image.network(
                          //     service.lawncoverphoto!,
                          //     width: 60,
                          //     height: 60,
                          //     fit: BoxFit.cover,
                          //     errorBuilder: (_, __, ___) =>
                          //         Image.asset(
                          //           'assets/placeholder_image.png',
                          //           width: 60,
                          //           height: 60,
                          //           fit: BoxFit.cover,
                          //         ),
                          //   )
                          //       : Image.asset(
                          //     'assets/placeholder_image.png',
                          //     width: 60,
                          //     height: 60,
                          //     fit: BoxFit.cover,
                          //   ),
                          // ),
                          SizedBox(width: 13.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Job ID: ${service.sId ?? 'N/A'}",
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  service.address ?? 'Unknown',
                                  style: const TextStyle(
                                    fontSize: 13,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "\$${service.price ?? 0}",
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      PrimaryButton(
                        text: "Send Request",
                        onPressed: () {
                          debugPrint(
                              "Service and Worker Id ${service.sId} $workerId");
                          mowerRebookRequest.mowerRebookRequest(
                              service.sId!, workerId!);

                          // TODO: Handle rebook logic
                        },
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
