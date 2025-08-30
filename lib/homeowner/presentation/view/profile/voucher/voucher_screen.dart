import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../viewmodels/home/home_viewmodel.dart';
import 'package:lawn_lemur/homeowner/presentation/view/profile/voucher/widget/discount_off.dart';

class VoucherScreen extends StatelessWidget {
  const VoucherScreen({super.key});

  // Generate unique green gradients for each item
  LinearGradient _generateCardGradient(int index) {
    final List<List<Color>> greenGradients = [
      [Color(0xFF81C784), Color(0xFF388E3C)], // Light Green to Dark Green
      [Color(0xFF4CAF50), Color(0xFF1B5E20)], // Medium Green to Dark Green
      [Color(0xFF66BB6A), Color(0xFF2C6B2F)], // Light Green to Olive Green
      [Color(0xFF2E7D32), Color(0xFF1B5E20)], // Dark Green to Very Dark Green
      [Color(0xFF8BC34A), Color(0xFF33691E)], // Yellow Green to Deep Green
    ];

    // Return gradient based on the index of the card
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: greenGradients[index % greenGradients.length],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          "Voucher",
          style: TextStyle(
            color: Color(0xff070707),
            fontWeight: FontWeight.w600,
            fontSize: 18.sp,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Consumer<HomeViewmodel>(
          builder: (context, homeProvider, _) {
            if (homeProvider.isPromoLoading) {
              return Center(child: CircularProgressIndicator());
            }

            if (homeProvider.errorMessage != null &&
                homeProvider.lastResponseStatus != 200) {
              return Center(child: Text('Server Error'));
            }

            final promoCodes = homeProvider.allPromoCodeModel?.promocodes ?? [];
            if (promoCodes.isEmpty) {
              return Center(child: Text('No promo codes available.'));
            }

            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: promoCodes.length,
                    itemBuilder: (context, index) {
                      final promo = promoCodes[index];

                      return Container(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                          elevation: 10,
                          shadowColor: Colors.black.withOpacity(0.2),
                          child: InkWell(
                            onTap: () {
                              // Handle card tap
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16.r),
                                gradient: _generateCardGradient(index),
                              ),
                              padding: EdgeInsets.all(16.r),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.local_offer,
                                        color: Colors.white,
                                        size: 28.sp,
                                      ),
                                      SizedBox(width: 12.w),
                                      Text(
                                        promo.title ?? 'No Title',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 20.sp,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 1.2,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 12.h),
                                  Text(
                                    promo.description ?? 'No Description',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  SizedBox(height: 12.h),
                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: 'Code: ',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white,
                                          ),
                                        ),
                                        TextSpan(
                                          text: ' ${promo.code}',
                                          style: TextStyle(
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 12.h),
                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: 'Expires: ',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white,
                                          ),
                                        ),
                                        TextSpan(
                                          text:
                                          ' ${promo.expiryDate?.split('T')[0] ?? 'N/A'}',
                                          style: TextStyle(
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
