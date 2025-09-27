import 'package:get/get.dart';

class CartController extends GetxController {
  final RxInt itemCount = 0.obs;

  void updateItemCount(int count) {
    itemCount.value = count;
  }
}