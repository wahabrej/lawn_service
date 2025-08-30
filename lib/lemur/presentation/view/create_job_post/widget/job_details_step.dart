
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../widgets/custom_text_field.dart';

class JobDetailsStep extends StatelessWidget {
  final TextEditingController addressController;
  final TextEditingController jobDescController;
  final TextEditingController priceController;
  final String lawnSize;
  final ValueChanged<String> onLawnSizeChanged;
  final DateTime? selectedDate;
  final ValueChanged<DateTime?> onDateSelected;
  final TimeOfDay? selectedTime;
  final ValueChanged<TimeOfDay?> onTimeSelected;

  const JobDetailsStep({
    super.key,
    required this.addressController,
    required this.jobDescController,
    required this.priceController,
    required this.lawnSize,
    required this.onLawnSizeChanged,
    required this.selectedDate,
    required this.onDateSelected,
    required this.selectedTime,
    required this.onTimeSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Address*",
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 8.h),
            CustomTextField(
              hintText: "Long Beach, CA, House-24, Road-9",
              controller: addressController,
            ),
            SizedBox(height: 16.h),
            Text(
              "Job Description*",
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 8.h),
            CustomTextField(
              hintText: "Example: Need lawn mowing front & backyard",
              controller: jobDescController,
              maxLines: 3,
            ),
            SizedBox(height: 16.h),
            Text(
              "Lawn Size",
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 8.h),
            DropdownButtonFormField<String>(
              value: lawnSize,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8.r)),
                  borderSide: const BorderSide(color: Color(0xffE9E9EA), width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8.r)),
                  borderSide: const BorderSide(color: Color(0xffE9E9EA), width: 1),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8.r)),
                  borderSide: const BorderSide(color: Color(0xffE9E9EA), width: 1),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 16,
                ),
              ),
              items: ["Not Sure", "Small", "Medium", "Large", "Extra Large"]
                  .map((size) => DropdownMenuItem(value: size, child: Text(size)))
                  .toList(),
              onChanged: (val) => onLawnSizeChanged(val!),
            ),
            SizedBox(height: 16.h),
            Text(
              "Price",
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 8.h),
            CustomTextField(
              hintText: "\$34",
              controller: priceController,
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 16.h),
            Text(
              "Choose Date*",
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 8.h),
            GestureDetector(
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (date != null) {
                  onDateSelected(date);
                }
              },
              child: CustomTextField(
                hintText: selectedDate != null
                    ? DateFormat.yMMMd().format(selectedDate!)
                    : "02/02/2025",
                suffixicon: 'assets/icons/date.png',
              ),
            ),
          ],
        ),
      ),
    );
  }
}