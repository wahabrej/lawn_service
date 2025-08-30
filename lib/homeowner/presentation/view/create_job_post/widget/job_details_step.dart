import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../../lemur/presentation/view/widgets/custom_text_field.dart';

class JobDetailsStep extends StatelessWidget {
  final TextEditingController addressController;
  final TextEditingController jobDescController;
  final TextEditingController priceController;
  final TextEditingController dateController;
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
    required this.dateController,
    required this.lawnSize,
    required this.onLawnSizeChanged,
    required this.selectedDate,
    required this.onDateSelected,
    required this.selectedTime,
    required this.onTimeSelected,
  });


  Future<void> _selectDateTime(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            datePickerTheme: DatePickerThemeData(
              headerHeadlineStyle: TextStyle( // <- title (selected date) text style
                fontSize: 16,  // make it smaller
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
          ),
          child: child!,
        );
      },
    );


    if (pickedDate != null) {
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: selectedTime ?? TimeOfDay.now(),
        helpText: 'Select Job Time',
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: Colors.green,
                onPrimary: Colors.white,
                onSurface: Colors.black,
              ),
            ),
            child: child!,
          );
        },
      );

      if (pickedTime != null) {
        onDateSelected(pickedDate);
        onTimeSelected(pickedTime);
        dateController.text =
        '${DateFormat.yMMMd().format(pickedDate)} ${pickedTime.format(context)}';
      }
    }
  }


  // Future<void> _selectDateTime(BuildContext context) async {
  //   final DateTime? pickedDate = await showDatePicker(
  //     context: context,
  //     initialDate: selectedDate ?? DateTime.now(),
  //     firstDate: DateTime.now(),
  //     lastDate: DateTime(2100),
  //   );
  //   if (pickedDate != null) {
  //     final TimeOfDay? pickedTime = await showTimePicker(
  //       context: context,
  //       initialTime: selectedTime ?? TimeOfDay.now(),
  //     );
  //     if (pickedTime != null) {
  //       onDateSelected(pickedDate);
  //       onTimeSelected(pickedTime);
  //       dateController.text = '${DateFormat.yMMMd().format(pickedDate)} ${pickedTime.format(context)}';
  //     }
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Address*',
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 8.h),
            CustomTextField(
              hintText: 'Long Beach, CA, House-24, Road-9',
              controller: addressController,
            ),
            SizedBox(height: 16.h),
            Text(
              'Job Description*',
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 8.h),
            CustomTextField(
              hintText: 'Example: Need lawn mowing front & backyard',
              controller: jobDescController,
              maxLines: 3,
            ),
            SizedBox(height: 16.h),
            Text(
              'How big is the area you need mowed?',
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 8.h),
            DropdownButtonFormField<String>(
              value: lawnSize,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8.r)),
                  borderSide: const BorderSide(
                    color: Color(0xffE9E9EA),
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8.r)),
                  borderSide: const BorderSide(
                    color: Color(0xffE9E9EA),
                    width: 1,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8.r)),
                  borderSide: const BorderSide(
                    color: Color(0xffE9E9EA),
                    width: 1,
                  ),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              ),
              isExpanded: true,
              items: [
                'Not Sure',
                'Tiny - Just a small patch (e.g. front yard only, takes ~10–15 min)',
                'Small - Front yard + a little backyard (takes ~20–30 min)',
                'Medium - Average front & backyard combo (takes ~30–45 min)',
                'Large - Bigger yard or corner lot (might take ~45–60 min)',
                'XL / Overgrown - Big property, thick grass, or it\'s been a while (60+ min or more effort)',
              ].map((size) => DropdownMenuItem(
                value: size,
                child: Row(
                  children: [
                    Radio<String>(
                      value: size,
                      groupValue: lawnSize,
                      onChanged: null,
                    ),
                    Expanded(
                      child: Text(
                        size,
                        style: TextStyle(fontSize: 13.sp, color: const Color(0xff777980)),
                        softWrap: true,
                      ),
                    ),
                  ],
                ),
              ))
                  .toList(),
              onChanged: (val) => onLawnSizeChanged(val!),
            ),
            SizedBox(height: 16.h),
            Text(
              'Price',
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 8.h),
            CustomTextField(
              hintText: '\$34',
              controller: priceController,
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 16.h),
            Text(
              'Choose Date*',
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 8.h),
            GestureDetector(
              onTap: () => _selectDateTime(context),  // Trigger the DateTime picker on tap
              child: AbsorbPointer(  // Prevent typing in the TextField
                child: TextField(
                  controller: dateController,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: selectedDate != null && selectedTime != null
                        ? '${DateFormat.yMMMd().format(selectedDate!)} ${selectedTime!.format(context)}'
                        : 'Select a date',
                    suffixIcon: Icon(Icons.calendar_today),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide: BorderSide(
                        color: Colors.grey,  // Set the border color to gray
                        width: 1,
                      ),
                    ),
                  ),
                  readOnly: true,  // Ensures the text field is not editable
                ),
              ),
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }
}
