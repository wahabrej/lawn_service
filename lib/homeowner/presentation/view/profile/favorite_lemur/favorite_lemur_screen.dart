import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/cors/constants/api_endpoints.dart';
import 'package:provider/provider.dart';

import '../../../viewmodels/favourite_lemur/favorite_lemur_provider.dart';

class FavoriteLemurScreen extends StatelessWidget {
  const FavoriteLemurScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FavoriteLemurProvider(),
      child: Consumer<FavoriteLemurProvider>(
        builder: (context, provider, _) {
          // Use the addPostFrameCallback to avoid calling fetchFavorites during build phase
          if (!provider.hasFetched && !provider.isLoading) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              provider.fetchFavorites(); // Fetch the data after the widget build phase
            });
          }

          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              title: Text(
                'Favorite Lemurs',
                style: TextStyle(
                  color: Color(0xff070707),
                  fontWeight: FontWeight.w600,
                  fontSize: 18.sp,
                ),
              ),
              centerTitle: true,
            ),
            body: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 20.h),
                  Text(
                    "List of favorite Lemurs",
                    style: TextStyle(
                      color: const Color(0xff4A4C56),
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  provider.isLoading
                      ? Center(child: CircularProgressIndicator())
                      : provider.favoriteLemurs.isEmpty
                      ? Expanded(
                    child: Center(
                      child: Text(
                        'No favorite lemurs to show',
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ),
                  )
                      : Expanded(
                    child: ListView.builder(
                      itemCount: provider.favoriteLemurs.length,
                      itemBuilder: (BuildContext context, int index) {
                        final lemur = provider.favoriteLemurs[index];
                        return Container(
                          margin: EdgeInsets.only(bottom: 16.h),
                          padding: EdgeInsets.all(12.w),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(color: const Color(0xffEEEEEE)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.08),
                                blurRadius: 1,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8.r),
                                child: Image.network(
                                  "${ApiEndpoints.baseUrl}/uploads/images/${lemur.worker?.avatar ?? ''}",
                                  height: 60.h,
                                  width: 60.h,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.star,
                                          size: 16.sp,
                                          color: Colors.orange,
                                        ),
                                        SizedBox(width: 4.w),
                                        Text(
                                          lemur.worker?.rating?.toString() ?? 'N/A',
                                          style: TextStyle(
                                            fontSize: 13.sp,
                                            color: Colors.grey.shade600,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      lemur.worker?.name ?? 'Unknown',
                                      style: TextStyle(
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black,
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      lemur.worker?.role ?? 'No role',
                                      style: TextStyle(
                                        fontSize: 13.sp,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: Icon(
                                  Icons.favorite,
                                  color: Colors.red,
                                  size: 26.sp,
                                ),
                                onPressed: () {
                                  // Remove favorite when clicked
                                  provider.removeFavorite(lemur.worker!.sId!);
                                  debugPrint("favourite lemur id: ${lemur.sId}");
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}