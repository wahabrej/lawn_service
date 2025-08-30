import 'package:flutter/cupertino.dart';

import '../../../domain/entities/my_jobs/my_jobs_data.dart';
import '../../../domain/usecases/my_job/fetch_my_jobs.dart';

class MyJobViewModel extends ChangeNotifier {
  late FetchMyJobs fetchMyJobs;
  MyJobViewModel({required this.fetchMyJobs});

  bool isLoading = false;
  bool isError = false;
  String errorMessage = '';
  MyJobsData? _myJobsData;
  MyJobsData? get myJobsData => _myJobsData;

  Future<void> fetchMyJobsData() async {
    isLoading = true;
    notifyListeners();
    try {
      _myJobsData = await fetchMyJobs.call();
      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      isError = true;
      errorMessage = e.toString();
      notifyListeners();
    }
  }
}
