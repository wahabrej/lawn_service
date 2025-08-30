import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/routes/route_names.dart';
import 'package:lawn_lemur/homeowner/presentation/view/widgets/primary_button.dart';
import '../../../../../../homeowner/presentation/view/widgets/custom_text_field.dart';

class LemurBankInfoScreen extends StatelessWidget {
  const LemurBankInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          'Card Details',
          style: TextStyle(
            color: Color(0xff070707),
            fontWeight: FontWeight.w600,
            fontSize: 18.sp,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card Number
            Text(
              "Card Number*",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 16.sp,
                color: Color(0xfff4A4C56),
              ),
            ),
            SizedBox(height: 6),
            CustomTextField(hintText: 'Card Number'),

            SizedBox(height: 20),

            // Expiry Date & CVV Row
            Row(
              children: [
                // Expiry Date
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Expiry Date*",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16.sp,
                          color: Color(0xfff4A4C56),
                        ),
                      ),
                      SizedBox(height: 6),
                      CustomTextField(hintText: 'MM/YY'),
                    ],
                  ),
                ),
                SizedBox(width: 16),
                // CVV
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "CVV*",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16.sp,
                          color: Color(0xfff4A4C56),
                        ),
                      ),
                      SizedBox(height: 6),
                      CustomTextField(hintText: '123'),
                    ],
                  ),
                ),
              ],
            ),
            Spacer(),
            PrimaryButton(text: "Add Card", onPressed: () {

              Navigator.pushNamed(context, RouteNames.lemur_parentScreens);
            }),
            SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
