import 'package:flutter/material.dart';
import '../../../domain/entities/active_post/active_post_entity.dart';
import '../../../domain/usecases/active_post/get_all_active_posts_usecase.dart';

class ActivePostProvider with ChangeNotifier {
  final GetAllActivePostsUseCase getAllActivePostsUseCase;

  ActivePostProvider(this.getAllActivePostsUseCase);

  ActivePostEntity? activePostEntity; // Holds the current active posts
  bool isLoading = false;
  String? error;
  bool hasMoreData = true; // Track if more pages are available

  // Function to fetch active posts with pagination
  Future<void> fetchActivePosts({int page = 1, int limit = 10}) async {
    if (!hasMoreData || isLoading) return; // Prevent fetching if no more data or already loading

    isLoading = true;
    error = null;
    notifyListeners();

    try {
      // Fetch posts for the current page
      final result = await getAllActivePostsUseCase(page: page, limit: limit);

      // Append new posts to the existing list
      if (result != null && result.services != null) {
        if (page == 1) {
          // For the first page, replace the data
          activePostEntity = result;
        } else {
          // For subsequent pages, append the new services
          activePostEntity = ActivePostEntity(
            count: result.count,
            services: [
              ...(activePostEntity?.services ?? []),
              ...result.services!,
            ],
            pagination: result.pagination,
          );
        }

        // Check if more data is available using PaginationEntity
        if (result.pagination != null &&
            (result.pagination!.page! >= result.pagination!.totalPages! ||
                result.services!.length < limit)) {
          hasMoreData = false;
        }
      } else {
        hasMoreData = false; // No data returned, stop further pagination
      }
    } catch (e) {
      error = e.toString();
      hasMoreData = false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Reset pagination state (optional, for refreshing the list)
  void reset() {
    activePostEntity = null;
    hasMoreData = true;
    isLoading = false;
    error = null;
    notifyListeners();
  }
}