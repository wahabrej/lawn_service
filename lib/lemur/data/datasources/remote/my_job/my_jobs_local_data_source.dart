import 'dart:convert';
import 'package:flutter/services.dart';

import '../../../model/my_jobs/my_jobs_data_model.dart';

abstract class MyJobsLocalDataSource {
  Future<MyJobsDataModel> getMyJobsData();
}

class MyJobsLocalDataSourceImpl implements MyJobsLocalDataSource {
  @override
  Future<MyJobsDataModel> getMyJobsData() async {
    final jsonString = await rootBundle.loadString('assets/dummy_data/my_jobs_data.json');
    final Map<String, dynamic> jsonMap = json.decode(jsonString);
    return MyJobsDataModel.fromJson(jsonMap);
  }
}
