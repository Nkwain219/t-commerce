import 'package:flutter/material.dart';
import 'package:t_commerce/features/model/onboarding_model.dart';

class OnboardingController extends ChangeNotifier {
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  final PageController pageController = PageController();

  final List<OnboardingModel> pages = [
    OnboardingModel(
      image: "assets/animations/onboarding/product.png",
      title: "Choose Product",
      description:
          "Browse through a variety of products and choose your favorite.",
    ),
    OnboardingModel(
      image: "assets/animations/onboarding/payment.png",
      title: "Make Payment",
      description: "Secure payment options to make your checkout easy.",
    ),
    OnboardingModel(
      image: "assets/animations/onboarding/order.png",
      title: "Get Your Order",
      description: "Fast delivery right to your doorstep.",
    ),
  ];

  void updateIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  void nextPage() {
    if (_currentIndex < pages.length - 1) {
      pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }
}
