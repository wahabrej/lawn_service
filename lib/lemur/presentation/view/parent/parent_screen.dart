// import 'package:flutter/material.dart';
// import 'package:lawn_lemur/presentation/view/parent/widget/bottom_navigation_bar.dart';
// import 'package:provider/provider.dart';
// import '../../viewmodels/parent/parent_screen_provider.dart';
//
// class ParentScreens extends StatefulWidget {
//   const ParentScreens({super.key});
//
//   @override
//   State<ParentScreens> createState() => _ParentScreensState();
// }
//
// class _ParentScreensState extends State<ParentScreens> {
//   @override
//   void initState() {
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       resizeToAvoidBottomInset: false,
//       body: Stack(
//         children: [
//           Consumer<ParentScreensProvider>(
//             builder: (context, parentScreenProvider, child) {
//               return IndexedStack(
//                 index: parentScreenProvider.selectedIndex,
//                 children: parentScreenProvider.screen,
//               );
//             },
//           ),
//           Align(alignment: Alignment.bottomCenter, child: CustomBottomBar()),
//         ],
//       ),
//     );
//   }
// }
