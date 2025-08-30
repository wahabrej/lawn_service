// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:lawn_lemur/cors/routes/route_names.dart';
// import 'package:lawn_lemur/homeowner/presentation/view/create_job_post/widget/job_details_step.dart';
// import 'package:lawn_lemur/homeowner/presentation/view/create_job_post/widget/review_step.dart';
// import 'dart:io';
// import 'package:lawn_lemur/homeowner/presentation/view/create_job_post/widget/upload_photo_step.dart';
//
// class CreatePostScreen extends StatefulWidget {
//   final String? fromScreen;
//   const CreatePostScreen({super.key, this.fromScreen});
//
//   @override
//   State<CreatePostScreen> createState() => _CreatePostScreenState();
// }
//
// class _CreatePostScreenState extends State<CreatePostScreen> {
//   final PageController _controller = PageController();
//   int _currentStep = 0;
//
//   File? selectedImage;
//   final addressController = TextEditingController();
//   final jobDescController = TextEditingController();
//   final priceController = TextEditingController();
//   final dateController = TextEditingController();
//   String lawnSize = "Not Sure";
//   DateTime? selectedDate;
//   TimeOfDay? selectedTime;
//
//   void pickImage() async {
//     final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
//     if (picked != null) {
//       setState(() => selectedImage = File(picked.path));
//     }
//   }
//
//   void nextPage() {
//     if (_currentStep < 2) {
//       debugPrint("Navigating to next step...");
//
//       _controller.nextPage(
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeIn,
//       );
//       setState(() => _currentStep++);
//     } else {
//       debugPrint("Submitting...");
//       debugPrint("Image: ${selectedImage?.path}");
//       debugPrint("Address: ${addressController.text}");
//       debugPrint("Description: ${jobDescController.text}");
//       debugPrint("Price: ${priceController.text}");
//       debugPrint("Lawn Size: $lawnSize");
//       debugPrint("Date: ${selectedDate.toString()}");
//       debugPrint("Time: ${selectedTime.toString()}");
//
//       showDialog(
//         context: context,
//         builder: (BuildContext context) {
//           return AlertDialog(
//             content: Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 Image.asset('assets/images/success.png'),
//                 SizedBox(height: 20.h),
//                 Text(
//                   "Job Post Created Successfully!",
//                   style: TextStyle(
//                     color: const Color(0xff070707),
//                     fontSize: 24.sp,
//                     fontWeight: FontWeight.w600,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//                 SizedBox(height: 12.h),
//                 Text(
//                   "Great job! We’ve shared your request with available Lemurs.",
//                   style: TextStyle(
//                     color: const Color(0xff777980),
//                     fontWeight: FontWeight.w400,
//                     fontSize: 14.sp,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//                 SizedBox(height: 20.h),
//                 SizedBox(
//                   width: MediaQuery.of(context).size.width * 0.8,
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xff1877F2),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(6.r),
//                       ),
//                     ),
//                     onPressed: () {
//                       Navigator.pushNamed(
//                         context,
//                         RouteNames.lemur_parentScreen,
//                       );
//                     },
//                     child: Text(
//                       "Done",
//                       style: TextStyle(
//                         color: const Color(0xffFFFFFF),
//                         fontWeight: FontWeight.w400,
//                         fontSize: 16.sp,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       );
//     }
//   }
//
//   Widget buildProgress() {
//     List<String> steps = ["Upload Photo", "Job Details", "Submit"];
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: List.generate(steps.length, (index) {
//               return Text(
//                 steps[index],
//                 style: TextStyle(
//                   fontSize: 14.sp,
//                   fontWeight: FontWeight.w500,
//                   color: index <= _currentStep ? Colors.green : Colors.black,
//                 ),
//               );
//             }),
//           ),
//           SizedBox(height: 8.h),
//           Stack(
//             alignment: Alignment.centerLeft,
//             children: [
//               Container(
//                 height: 2,
//                 color: Colors.grey[300],
//               ),
//               FractionallySizedBox(
//                 widthFactor: (_currentStep + 1) / steps.length,
//                 child: Container(
//                   height: 2,
//                   color: Colors.green,
//                 ),
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: List.generate(steps.length, (index) {
//                   bool isActive = index <= _currentStep;
//                   return Container(
//                     height: 20,
//                     width: 20,
//                     decoration: BoxDecoration(
//                       color: isActive ? Colors.green : Colors.white,
//                       border: Border.all(
//                         color: Colors.green,
//                         width: 1,
//                       ),
//                       shape: BoxShape.circle,
//                     ),
//                   );
//                 }),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: widget.fromScreen != 'parentScreen'
//           ? AppBar(
//         centerTitle: true,
//         title: const Text("Create Post"),
//         backgroundColor: Colors.transparent,
//       )
//           : null,
//       body: SafeArea(
//         child: Column(
//           children: [
//             buildProgress(),
//             Expanded(
//               child: PageView(
//                 controller: _controller,
//                 physics: const NeverScrollableScrollPhysics(),
//                 children: [
//                   UploadPhotoStep(onPickImage: pickImage),
//                   JobDetailsStep(
//                     addressController: addressController,
//                     jobDescController: jobDescController,
//                     priceController: priceController,
//                     dateController: dateController,
//                     lawnSize: lawnSize,
//                     onLawnSizeChanged: (val) => setState(() => lawnSize = val),
//                     selectedDate: selectedDate,
//                     onDateSelected: (date) => setState(() => selectedDate = date),
//                     selectedTime: selectedTime,
//                     onTimeSelected: (time) => setState(() => selectedTime = time),
//                   ),
//                   ReviewStep(
//                     selectedImage: selectedImage,
//                     address: addressController.text,
//                     description: jobDescController.text,
//                     lawnSize: lawnSize,
//                     price: priceController.text,
//                     selectedDate: selectedDate,
//                     selectedTime: selectedTime,
//                   ),
//                 ],
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: SizedBox(
//                 width: double.infinity,
//                 height: 50,
//                 child: OutlinedButton(
//                   onPressed: nextPage,
//                   style: OutlinedButton.styleFrom(
//                     side: BorderSide(
//                       color: _currentStep == 2
//                           ? Colors.green
//                           : const Color(0xff1877F2),
//                       width: 1.5,
//                     ),
//                     backgroundColor: _currentStep == 2
//                         ? const Color(0xff2A9C46)
//                         : Colors.white,
//                     foregroundColor: _currentStep == 2
//                         ? Colors.white
//                         : const Color(0xff1877F2),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   ),
//                   child: Text(
//                     _currentStep == 2 ? "Submit" : "Next",
//                     style: TextStyle(
//                       fontWeight: FontWeight.w400,
//                       fontSize: 16.sp,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   @override
//   void dispose() {
//     addressController.dispose();
//     jobDescController.dispose();
//     priceController.dispose();
//     dateController.dispose();
//     _controller.dispose();
//     super.dispose();
//   }
// }