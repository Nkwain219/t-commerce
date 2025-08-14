import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:t_commerce/features/control/Onboarding.dart';

class OnboardingScreens extends StatelessWidget {
  const OnboardingScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<OnboardingController>();

    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: vm.pageController,
                itemCount: vm.pages.length,
                onPageChanged: vm.updateIndex,
                itemBuilder: (_, index) {
                  final page = vm.pages[index];
                  return Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text('${vm.currentIndex + 1}/${vm.pages.length}',style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),),
                        ],
                      ),
                      SizedBox(height: 20.h,),
                      Image.asset(page.image, height: 500.h,width: 500.h,),
                      SizedBox(height: 30.h),
                      Text(
                        page.title,
                        style: TextStyle(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF000000),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 15.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 30.w),
                        child: Text(
                          page.description,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFa8a8a9),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            SizedBox(height: 20.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ...List.generate(vm.pages.length, (index) => Container(
                  margin: EdgeInsets.all(4.w),
                  width: vm.currentIndex == index ? 12.w : 8.w,
                  height: vm.currentIndex == index ? 12.w : 8.w,
                  decoration: BoxDecoration(
                    color: vm.currentIndex == index ? Colors.blue : Colors.grey,
                    shape: BoxShape.circle,
                  ),
                ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
