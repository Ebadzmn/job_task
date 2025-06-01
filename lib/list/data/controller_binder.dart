import 'package:get/get.dart';
import 'package:jobtask/list/networkCaller/network_caller.dart';

class ControllerBinder extends Bindings {
  @override
  void dependencies() {
    Get.put(NetworkCaller());
  }
}