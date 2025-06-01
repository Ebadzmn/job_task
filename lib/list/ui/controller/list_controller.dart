
import 'package:get/get.dart';
import 'package:jobtask/list/networkCaller/network_caller.dart';
import 'package:jobtask/list/ui/controller/db_helper.dart';

class ListController extends GetxController {
  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<dynamic> _dataList = [];
  List<dynamic> get dataList => _dataList;

  Future<bool> getList() async {
    bool isSuccess = false;

    try {
      final NetworkResponse response = await Get.find<NetworkCaller>().getRequest(
        url: 'https://jsonplaceholder.typicode.com/posts',
      );

      if (response.isSuccess) {
        isSuccess = true;
        _errorMessage = null;
        _dataList = response.responseData ?? [];

        await DBHelper.insertPosts(_dataList);
      } else {
        _errorMessage = 'Failed to fetch data: ${response.statusCode}';

        final localData = await DBHelper.getPosts();
        if (localData.isNotEmpty) {
          _dataList = localData;
          _errorMessage = null;
          isSuccess = true;
        }
      }
    } catch (e) {
      _errorMessage = 'No internet. Loading from offline cache.';

      final localData = await DBHelper.getPosts();
      if (localData.isNotEmpty) {
        _dataList = localData;
        _errorMessage = null;
        isSuccess = true;
      } else {
        _errorMessage = 'No internet and no cached data available.';
      }
    }

    update();
    return isSuccess;
  }
}


