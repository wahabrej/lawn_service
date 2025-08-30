// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:provider/provider.dart';
// import '../../../../../cors/theme/app_colors.dart';
// import '../../../viewmodels/parent/parent_screen_provider.dart';
//
// class CustomBottomBar extends StatelessWidget {
//   const CustomBottomBar({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 78.h,
//       width: double.infinity,
//       decoration: BoxDecoration(color: const Color(0XFFF6F8FA)),
//       padding: EdgeInsets.only(bottom: 20),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           // Home Button
//           Expanded(
//             child: GestureDetector(
//               onTap: () {
//                 context.read<ParentScreensProvider>().onSelectedIndex(
//                   0,
//                 ); // Update to 0 for Home
//               },
//               child: Consumer<ParentScreensProvider>(
//                 builder: (_, parentScreenProvider, child) {
//                   bool isSelected = parentScreenProvider.selectedIndex == 0;
//                   return buildNavItem(
//                     icon: 'assets/icons/home.png',
//                     label: "Home",
//                     isSelected: isSelected,
//                   );
//                 },
//               ),
//             ),
//           ),
//
//           // Invest Button
//           Expanded(
//             child: GestureDetector(
//               onTap: () {
//                 context.read<ParentScreensProvider>().onSelectedIndex(
//                   1,
//                 ); // Update to 1 for Invest
//               },
//               child: Consumer<ParentScreensProvider>(
//                 builder: (_, parentScreenProvider, child) {
//                   bool isSelected = parentScreenProvider.selectedIndex == 1;
//                   return buildNavItem(
//                     icon: 'assets/icons/invest.png',
//                     label: "Invest",
//                     isSelected: isSelected,
//                   );
//                 },
//               ),
//             ),
//           ),
//
//           // History Button
//           Expanded(
//             child: GestureDetector(
//               onTap: () {
//                 context.read<ParentScreensProvider>().onSelectedIndex(
//                   2,
//                 ); // Update to 2 for History
//               },
//               child: Consumer<ParentScreensProvider>(
//                 builder: (_, parentScreenProvider, child) {
//                   bool isSelected = parentScreenProvider.selectedIndex == 2;
//                   return buildNavItem(
//                     icon: 'assets/icons/history.png',
//                     label: "History",
//                     isSelected: isSelected,
//                   );
//                 },
//               ),
//             ),
//           ),
//
//           // Profile Button
//           Expanded(
//             child: GestureDetector(
//               onTap: () {
//                 context.read<ParentScreensProvider>().onSelectedIndex(
//                   3,
//                 ); // Update to 3 for Profile
//               },
//               child: Consumer<ParentScreensProvider>(
//                 builder: (_, parentScreenProvider, child) {
//                   bool isSelected = parentScreenProvider.selectedIndex == 3;
//                   return buildNavItem(
//                     icon: 'assets/icons/profile.png',
//                     label: "Profile",
//                     isSelected: isSelected,
//                   );
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget buildNavItem({
//     required String icon,
//     required String label,
//     required bool isSelected,
//   }) {
//     return Container(
//       height: 56.h,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(50.r),
//         color: Colors.transparent,
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Image.asset(
//             icon,
//             width: 28,
//             height: 28,
//             color: isSelected ? AppColors.primary : Colors.grey,
//           ),
//           SizedBox(height: 4.h),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 12.sp,
//               fontWeight: FontWeight.w400,
//               color: AppColors.textSecondary,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
