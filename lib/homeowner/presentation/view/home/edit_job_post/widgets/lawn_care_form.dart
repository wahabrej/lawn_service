import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../../../cors/theme/app_colors.dart';
import '../../../../../../lemur/presentation/view/widgets/custom_text_field.dart';

class LawnCareForm extends StatefulWidget {
  final TextEditingController addressController;
  final TextEditingController jobDescriptionController;
  final TextEditingController priceController;
  final String lawnSize;
  final DateTime? selectedDate;
  final ValueChanged<String> onAddressChanged;
  final ValueChanged<String> onDescriptionChanged;
  final ValueChanged<String> onPriceChanged;
  final ValueChanged<String> onSizeChanged;
  final ValueChanged<DateTime> onDatePicked;

  const LawnCareForm({
    super.key,
    required this.addressController,
    required this.jobDescriptionController,
    required this.priceController,
    required this.lawnSize,
    required this.selectedDate,
    required this.onAddressChanged,
    required this.onDescriptionChanged,
    required this.onPriceChanged,
    required this.onSizeChanged,
    required this.onDatePicked,
  });

  @override
  _LawnCareFormState createState() => _LawnCareFormState();
}

class _LawnCareFormState extends State<LawnCareForm> {
  Future<void> _selectDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: widget.selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2101),
    );
    if (pickedDate != null) widget.onDatePicked(pickedDate);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label('Address*'),
          SizedBox(height: 8.h),
          CustomTextField(
            controller: widget.addressController,
            hintText: 'Enter address',
            keyboardType: TextInputType.text,
            onChanged: widget.onAddressChanged,
          ),
          SizedBox(height: 16.h),

          _label('Job Description*'),
          SizedBox(height: 8.h),
          CustomTextField(
            controller: widget.jobDescriptionController,
            hintText: 'Enter job description',
            maxLines: 3,
            keyboardType: TextInputType.text,
            onChanged: widget.onDescriptionChanged,
          ),
          SizedBox(height: 16.h),

          _label('Lawn Size'),
          SizedBox(height: 8.h),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: AppColors.borderGray, width: 1),
            ),
            child: Padding(
              padding: EdgeInsets.only(left: 16.w),
              child: DropdownButton<String>(
                value: widget.lawnSize,
                onChanged: (String? newValue) {
                  if (newValue != null) widget.onSizeChanged(newValue);
                },
                isExpanded: true,
                underline: const SizedBox(),
                icon: Icon(Icons.arrow_drop_down, color: AppColors.textSecondary),
                items: <String>['Not Sure', 'Small', 'Medium', 'Large']
                    .map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value, style: TextStyle(fontSize: 16.sp, color: AppColors.textSecondary)),
                  );
                }).toList(),
              ),
            ),
          ),
          SizedBox(height: 16.h),

          _label('Price*'),
          SizedBox(height: 8.h),
          CustomTextField(
            controller: widget.priceController,
            hintText: 'Enter price',
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: widget.onPriceChanged,
          ),
          SizedBox(height: 16.h),

          _label('Choose Date*'),
          SizedBox(height: 8.h),
          GestureDetector(
            onTap: _selectDate,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 14.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: AppColors.borderGray, width: 1),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 16.w),
                    child: Text(
                      widget.selectedDate == null
                          ? 'Select date'
                          : DateFormat('MM/dd/yyyy').format(widget.selectedDate!),
                      style: TextStyle(fontSize: 16.sp, color: AppColors.textSecondary),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 16.w),
                    child: Image.asset(
                      'assets/icons/calender.png',
                      width: 24.w,
                      height: 24.h,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _label(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.textSecondary,
      ),
    );
  }
}
