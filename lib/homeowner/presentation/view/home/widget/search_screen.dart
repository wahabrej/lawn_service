import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../../cors/constants/api_endpoints.dart';
import '../../../viewmodels/search/search_viewmodel.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SearchViewModel(),
      child: Consumer<SearchViewModel>(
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
                  hintText: 'Search jobs by location',
                  filled: true,
                  fillColor: const Color(0xffF9F9FA),
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: viewModel.searchController.text.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: viewModel.clearSearch,
                  )
                      : null,
                  contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 16.w),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(42.r),
                    borderSide: BorderSide.none,
                  ),
                ),
                onFieldSubmitted: (value) {
                  if (value.isNotEmpty) {
                    viewModel.searchWorkersByLocation(value);
                  }
                },
              ),
            ),
            body: Stack(
              children: [
                if (viewModel.isLoadingSuggestions || viewModel.isLoadingResults)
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
                else if (viewModel.searchController.text.isEmpty || viewModel.suggestedLocations.isNotEmpty)
                    ListView.separated(
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                      itemCount: viewModel.suggestedLocations.length,
                      separatorBuilder: (_, __) => Divider(indent: 72.w, endIndent: 20.w, height: 10.h),
                      itemBuilder: (context, index) {
                        final location = viewModel.suggestedLocations[index];
                        return ListTile(
                          leading: Icon(Icons.location_on, size: 24.w, color: Colors.grey[600]),
                          title: Text(
                            location,
                            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16.sp),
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
                        separatorBuilder: (_,  __) => Divider(indent: 72.w, endIndent: 20.w, height: 10.h),
                        itemBuilder: (context, index) {
                          final worker = viewModel.searchResults[index];
                          return ListTile(
                            leading: ClipOval(
                              child: worker.avatar != null && worker.avatar!.isNotEmpty
                                  ? Image.network(
                                "${ApiEndpoints.baseUrl}/uploads/images/${worker.avatar! ?? ''}",
                                //worker.avatar!,
                                width: 50.w,
                                height: 50.w,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) => Image.asset(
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
                            ),
                            title: Text(
                              worker.name ?? 'Unknown Worker',
                              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16.sp),
                            ),
                            subtitle: Text(
                              '${worker.city ?? ''} ${worker.state ?? ''} ${worker.country ?? ''}'.trim(),
                              style: TextStyle(fontSize: 14.sp, color: Colors.grey[700]),
                            ),
                            onTap: () {
                              print('Tapped on worker: ${worker.sId}');
                            },
                          );
                        },
                      )
                    else
                      Center(
                        child: Text(
                          viewModel.searchController.text.isNotEmpty
                              ? 'No results found for "${viewModel.searchController.text}"'
                              : 'Start typing to search for jobs by location',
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
