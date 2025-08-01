

import 'package:get/get.dart';
import '../controllers/bible_controller.dart';

class Binding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => BibleController(Get.find()));

  }

}