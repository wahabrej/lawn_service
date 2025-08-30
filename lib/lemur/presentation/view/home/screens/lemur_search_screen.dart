import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../../cors/constants/api_endpoints.dart';
import '../../../../../cors/routes/route_names.dart';
import '../../../viewmodels/home/home_viewmodel.dart';
import '../../../viewmodels/search/lemur_search_view_model.dart';
import '../../../model/all_jobs_model.dart';

class LemurSearchScreen extends StatefulWidget {
  const LemurSearchScreen({super.key});

  @override
  State<LemurSearchScreen> createState() => _LemurSearchScreenState();
}

class _LemurSearchScreenState extends State<LemurSearchScreen> {
  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<HomeProviderLemur>(context, listen: false);
    return ChangeNotifierProvider(
      create: (_) => LemurSearchViewModel(),
      child: Consumer<LemurSearchViewModel>(
        builder: (context, viewModel, child) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              automaticallyImplyLeading: true,
              elevation: 0,
              backgroundColor: Colors.transparent,
              title: TextFormField(
                controller: viewModel.searchController,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: 'Search services by location',
                  filled: true,
                  fillColor: const Color(0xffF9F9FA),
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon:
                      viewModel.searchController.text.isNotEmpty
                          ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: viewModel.clearSearch,
                          )
                          : null,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 0,
                    horizontal: 16.w,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(42.r),
                    borderSide: BorderSide.none,
                  ),
                ),
                onFieldSubmitted: (value) {
                  if (value.isNotEmpty) {
                    viewModel.searchServicesByLocation(value);
                  }
                },
              ),
            ),
            body: Stack(
              children: [
                if (viewModel.isLoadingSuggestions ||
                    viewModel.isLoadingResults)
                  const Center(child: CircularProgressIndicator())
                else if (viewModel.errorMessage != null)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        'Error: ${viewModel.errorMessage}',
                        style: const TextStyle(color: Colors.red, fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                else if (viewModel.searchController.text.isEmpty ||
                    viewModel.suggestedLocations.isNotEmpty)
                  ListView.separated(
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    itemCount: viewModel.suggestedLocations.length,
                    separatorBuilder:
                        (_, __) => Divider(
                          indent: 72.w,
                          endIndent: 20.w,
                          height: 10.h,
                        ),
                    itemBuilder: (context, index) {
                      final location = viewModel.suggestedLocations[index];
                      return ListTile(
                        leading: Icon(
                          Icons.location_on,
                          size: 24.w,
                          color: Colors.grey[600],
                        ),
                        title: Text(
                          location,
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16.sp,
                          ),
                        ),
                        onTap: () {
                          viewModel.setTextAndSearch(location);
                        },
                      );
                    },
                  )
                else if (viewModel.searchResults.isNotEmpty)
                  ListView.separated(
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    itemCount: viewModel.searchResults.length,
                    separatorBuilder:
                        (_, __) => Divider(
                          indent: 72.w,
                          endIndent: 20.w,
                          height: 10.h,
                        ),
                    itemBuilder: (context, index) {
                      final service = viewModel.searchResults[index];
                      return ListTile(
                        leading:
                            service.lawncoverphoto != null &&
                                    service.lawncoverphoto!.isNotEmpty
                                ? Image.network(
                                  "${ApiEndpoints.baseUrl}/uploads/images/${service.lawncoverphoto!}",
                                  width: 50.w,
                                  height: 50.w,
                                  fit: BoxFit.cover,
                                  errorBuilder:
                                      (
                                        context,
                                        error,
                                        stackTrace,
                                      ) => Image.asset(
                                        'assets/images/placeholder_avatar.png',
                                        width: 50.w,
                                        height: 50.w,
                                        fit: BoxFit.cover,
                                      ),
                                )
                                : Image.asset(
                                  'assets/images/placeholder_avatar.png',
                                  width: 50.w,
                                  height: 50.w,
                                  fit: BoxFit.cover,
                                ),
                        title: Text(
                          service.address ?? 'Unknown Service',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16.sp,
                          ),
                        ),
                        subtitle: Text(
                          service.description ?? '',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.grey[700],
                          ),
                        ),
                        onTap: () {
                          final service2 = Services(
                            sId: service.sId,
                            address: service.address,
                            description: service.description,
                            size: service.size,
                            price: service.price,
                            date: service.date,
                            lawncoverphoto: service.lawncoverphoto,
                            createdAt: service.createdAt,
                            updatedAt: service.updatedAt,
                            iV: service.iV,
                          );

                          homeProvider.setJobId(service.sId.toString());
                          Navigator.pushNamed(
                            context,
                            RouteNames.lemur_jobDetailsScreen,
                            arguments: service2,
                          );
                        },
                      );
                    },
                  )
                else
                  Center(
                    child: Text(
                      viewModel.searchController.text.isNotEmpty
                          ? 'No results found for "${viewModel.searchController.text}"'
                          : 'Start typing to search for services by location',
                      style: TextStyle(fontSize: 16.sp, color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
