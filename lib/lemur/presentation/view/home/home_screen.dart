import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lawn_lemur/lemur/presentation/view/home/widget/search_widget.dart';
import 'package:lawn_lemur/lemur/presentation/view/home/widget/welcome_10_card_lemur.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';
import '../../../../homeowner/presentation/view/home/widget/welcome_10_card.dart';
import '../../viewmodels/home/home_viewmodel.dart';
import '../my_job/widgets/active_post_card_widget.dart';
import '../../../../cors/services/location_service.dart';
import '../../../../cors/theme/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final LocationService _locationService;
  String _currentAddress = 'Getting your current location...';

  @override
  void initState() {
    super.initState();
    _locationService = LocationService();
    _locationService.locationStream.listen((location) {
      setState(() {
        _currentAddress = location;
      });
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final homeProvider = Provider.of<HomeProviderLemur>(
        context,
        listen: false,
      );
      if (homeProvider.successMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(homeProvider.successMessage!),
            duration: const Duration(seconds: 2),
          ),
        );
        homeProvider.clearSuccessMessage();
      }
      homeProvider.addListener(() {
        if (homeProvider.errorMessage != null &&
            homeProvider.lastResponseStatus != null) {
          String message = homeProvider.errorMessage!;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(message),
              duration: const Duration(seconds: 2),
            ),
          );
        } else if (homeProvider.successMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(homeProvider.successMessage!),
              duration: const Duration(seconds: 2),
            ),
          );
          homeProvider.clearSuccessMessage();
        }
      });
    });
  }

  @override
  void dispose() {
    _locationService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeProviderLemur>(
      builder: (context, homeProvider, _) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: RefreshIndicator(
                onRefresh: () async {
                  await homeProvider.getAllJobs();
                  await homeProvider.getPromoCode();
                },
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 15.h),
                      _buildLocationBar(context),
                      SizedBox(height: 21.h),
                      const SearchWidget(),
                      const Welcome10CardLemur(),
                      SizedBox(height: 20.h),
                      Text(
                        "Active Posts",
                        style: TextStyle(
                          color: const Color(0xff070707),
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 12.h),
                      _buildJobList(homeProvider),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLocationBar(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset('assets/icons/location.png', height: 24.h, width: 24.w),
        SizedBox(width: 8.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Home",
              style: TextStyle(
                color: const Color(0xff070707),
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
              ),
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.6,
              child: Text(
                _currentAddress,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14.sp,
                  color: const Color(0xff777980),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildJobList(HomeProviderLemur homeProvider) {
    if (homeProvider.isPaginationLoading && homeProvider.currentPage == 1) {
      return Center(
        child: LoadingAnimationWidget.staggeredDotsWave(
          color: AppColors.buttonColor, // Match theme
          size: 40.w,
        ),
      );
    } else if (homeProvider.allJobs?.services?.isNotEmpty == true) {
      return SizedBox(
        height: 420.h,
        child: NotificationListener<ScrollNotification>(
          onNotification: (ScrollNotification notification) {
            if (notification is ScrollEndNotification &&
                notification.metrics.pixels >=
                    notification.metrics.maxScrollExtent - 50) {
              debugPrint(
                "Scroll position: ${notification.metrics.pixels}, Max: ${notification.metrics.maxScrollExtent}",
              );
              debugPrint("currentPage: ${homeProvider.currentPage}");
              debugPrint("totalPages: ${homeProvider.totalPages}");
              debugPrint(
                "isPaginationLoading: ${homeProvider.isPaginationLoading}",
              );

              if (!homeProvider.isPaginationLoading &&
                  (homeProvider.totalPages == null ||
                      homeProvider.currentPage < homeProvider.totalPages!)) {
                debugPrint("Fetching next page...");
                homeProvider.getAllJobs(page: homeProvider.currentPage + 1);
              } else {
                debugPrint(
                  "Pagination not triggered: either loading or max page reached",
                );
              }
            }
            return false;
          },
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: homeProvider.allJobs!.services!.length,
            itemBuilder: (context, i) {
              final service = homeProvider.allJobs!.services![i];
              return ActivePostCard(service: service);
            },
          ),
        ),
      );
    } else {
      return Center(
        child: Text('No services available', style: TextStyle(fontSize: 16.sp)),
      );
    }
  }
}