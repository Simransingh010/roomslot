import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VerificationController extends GetxController {
  static VerificationController get instance => Get.find();

  final pageController = PageController();
  Rx<int> currentPage = 0.obs;

  // Data storage
  RxMap<String, dynamic> userData = <String, dynamic>{}.obs;

  void updatePageIndicator(int index) {
    currentPage.value = index;
  }

  void updateUserData(Map<String, dynamic> data) {
    userData.addAll(data);
  }

  void nextPage() {
    if (currentPage.value < 2) {
      int nextPage = currentPage.value + 1;
      pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
      currentPage.value = nextPage;
    }
  }

  void skipPage() {
    if (currentPage.value < 2) {
      pageController.jumpToPage(2);
    }
  }

  void dotNavigationClick(int index) {
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
}
