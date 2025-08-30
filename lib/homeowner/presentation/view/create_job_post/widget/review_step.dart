import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'dart:io';

class ReviewStep extends StatelessWidget {
  final File? selectedImage;
  final String address;
  final String description;
  final String lawnSize;
  final String price;
  final DateTime? selectedDate;
  final TimeOfDay? selectedTime;

  const ReviewStep({
    super.key,
    this.selectedImage,
    required this.address,
    required this.description,
    required this.lawnSize,
    required this.price,
    required this.selectedDate,
    required this.selectedTime,
  });

  Widget buildReviewRow({
    required String iconPath,
    required String title,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(iconPath, width: 20.w, height: 20.h),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff070707),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: const Color(0xff777980),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    print('ReviewStep: Selected image path: ${selectedImage?.path ?? 'null'}');

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              'Review Job Details',
              style: TextStyle(
                color: const Color(0xff070707),
                fontWeight: FontWeight.w600,
                fontSize: 18.sp,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xffE9E9EA)),
                borderRadius: BorderRadius.circular(12),
                color: Colors.transparent,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                    child: selectedImage != null
                        ? Image.file(
                      selectedImage!,
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        print('Error loading image: $error');
                        return Image.asset(
                          'assets/images/field_1.png',
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        );
                      },
                    )
                        : Image.asset(
                      'assets/images/field_1.png',
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Job Summary',
                          style: TextStyle(
                            color: const Color(0xff070707),
                            fontWeight: FontWeight.w600,
                            fontSize: 18.sp,
                          ),
                        ),
                        SizedBox(height: 16.h),
                        buildReviewRow(
                          iconPath: 'assets/icons/location.png',
                          title: 'Address',
                          value: address.isNotEmpty ? address : '421 Lakeview Drive, LA',
                        ),
                        buildReviewRow(
                          iconPath: 'assets/icons/description.png',
                          title: 'Job Description',
                          value: description.isNotEmpty
                              ? description
                              : 'I want to mow my lawn. Front and backyard need mowing. Grass is medium height.',
                        ),
                        buildReviewRow(
                          iconPath: 'assets/icons/date.png',
                          title: 'Date & Time',
                          value: selectedDate != null && selectedTime != null
                              ? '${DateFormat.yMMMMd().format(selectedDate!)} - ${selectedTime!.format(context)}'
                              : 'May 20, 2025',
                        ),
                        buildReviewRow(
                          iconPath: 'assets/icons/price.png',
                          title: 'Price',
                          value: price.isNotEmpty ? '\$$price' : '\$50',
                        ),
                        buildReviewRow(
                          iconPath: 'assets/icons/size.png',
                          title: 'Lawn Size',
                          value: lawnSize,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}