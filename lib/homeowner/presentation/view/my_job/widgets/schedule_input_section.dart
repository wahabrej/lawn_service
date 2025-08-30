import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../../cors/theme/app_colors.dart';

class ScheduleInputSection extends StatefulWidget {
  const ScheduleInputSection({Key? key}) : super(key: key);

  @override
  State<ScheduleInputSection> createState() => _ScheduleInputSectionState();
}

class _ScheduleInputSectionState extends State<ScheduleInputSection> {
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay(hour: 10, minute: 0);
  final TextEditingController notesController = TextEditingController();

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  Future<void> _pickTime() async {
    final TimeOfDay? picked =
    await showTimePicker(context: context, initialTime: selectedTime);
    if (picked != null) {
      setState(() => selectedTime = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFieldLabel("Date"),
          _buildTapField(
            value: DateFormat('MM/dd/yyyy').format(selectedDate),
            icon: Icons.calendar_today_outlined,
            onTap: _pickDate,
          ),
          SizedBox(height: 16.h),
          _buildFieldLabel("Time"),
          _buildTapField(
            value: selectedTime.format(context),
            icon: Icons.access_time_outlined,
            onTap: _pickTime,
          ),
          SizedBox(height: 16.h),
          _buildFieldLabel("Notes (Optional)"),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: AppColors.white,
              border: Border.all(color: AppColors.borderGray),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: TextFormField(
              controller: notesController,
              maxLines: 1,
              style: TextStyle(
                fontSize: 14.sp,
                color: AppColors.textGraySecondary,
              ),
              decoration: InputDecoration.collapsed(
                hintText: 'Lawn mowing service - weekly',
                hintStyle: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.textGraySecondary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFieldLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        color: AppColors.textGray,
        fontSize: 16.sp,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildTapField({
    required String value,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.borderGray),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 14.sp,
                color: AppColors.textGraySecondary,
              ),
            ),
            Icon(icon, size: 18.sp, color: AppColors.grey),
          ],
        ),
      ),
    );
  }
}
