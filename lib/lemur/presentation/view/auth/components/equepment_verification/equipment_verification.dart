import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/routes/route_names.dart';
import 'package:lawn_lemur/homeowner/presentation/view/widgets/primary_button.dart';

class EquipmentVerification extends StatefulWidget {
  const EquipmentVerification({super.key});

  @override
  State<EquipmentVerification> createState() => _EquipmentVerificationState();
}

class _EquipmentVerificationState extends State<EquipmentVerification> {
  bool hasLawnMower = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 32.h),
              Center(
                child: Text(
                  "Equipment Verification",
                  style: TextStyle(
                    color: const Color(0xff070707),
                    fontWeight: FontWeight.w600,
                    fontSize: 24.sp,
                  ),
                ),
              ),
              SizedBox(height: 19.h),
              Image.asset("assets/images/verification.png"),
              SizedBox(height: 61.h),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Required Equipment",
                  style: TextStyle(
                    color: const Color(0xff070707),
                    fontWeight: FontWeight.w600,
                    fontSize: 18.sp,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                "Please confirm that you have the necessary equipment to complete lawn mowing jobs.",
                style: TextStyle(
                  color: const Color(0xff777980),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 20.h),
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: const Color(0xffF8F8F8),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Lawn Mower",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Row(
                      children: [
                        Checkbox(
                          activeColor: Color(0xff299C46),
                          value: hasLawnMower,
                          onChanged: (value) {
                            setState(() {
                              hasLawnMower = value ?? false;
                            });
                          },
                        ),
                        Expanded(
                          child: Text(
                            "Do you have a lawn mower that you are able to use for the jobs?",
                            style: TextStyle(
                              color: Color(0xff4A4C56),
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 37.h),
              PrimaryButton(
                text: "Continue",
                onPressed: () {
                  if (!hasLawnMower) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Please confirm your equipment first",
                          style: TextStyle(
                            color: Color(0xff4A4C56),
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    );
                    return;
                  }
                  Navigator.pushNamed(context, RouteNames.multiStepScreenLemur);
                },
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}
