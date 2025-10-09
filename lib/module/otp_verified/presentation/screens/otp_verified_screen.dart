import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:lottie/lottie.dart';
import 'package:noviindus/core/colors/colors.dart';
import 'package:noviindus/module/otp_verified/presentation/widgets/mobile_number_widget.dart';
import 'package:provider/provider.dart';

import '../provider/otp_provider.dart';

class OtpVerifiedScreen extends StatelessWidget {
  const OtpVerifiedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final otpProvider = Provider.of<OtpProvider>(context);

    return Scaffold(
      resizeToAvoidBottomInset: true, // Enables resizing when keyboard opens
      backgroundColor: blackBackground,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: Stack(
            children: [
              SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight:
                        MediaQuery.of(context).size.height -
                        MediaQuery.of(context).padding.top -
                        MediaQuery.of(context).padding.bottom,
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Gap(100.h),
                        Text(
                          "Enter Your\nMobile Number",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Gap(30.h),
                        Text(
                          "Lorem ipsum dolor sit amet consectetur. Porta at id hac vitae. Et tortor at vehicula euismod mi viverra.",
                          style: TextStyle(
                            color: text1,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Gap(20.h),
                        SizedBox(
                          height: 56.h,
                          width: double.infinity,
                          child: MobileNumberInput(),
                        ),
                        Spacer(),
                        Padding(
                          padding: EdgeInsets.only(bottom: 200.h),
                          child: Center(
                            child: GestureDetector(
                              onTap: () {
                                otpProvider.onContinuePressed(
                                  otpProvider.selectedCountryCode.toString(),
                                  otpProvider.phoneController.text,
                                  context,
                                );
                                // otpProvider.verifyOtp();
                              },
                              child: Container(
                                padding: EdgeInsets.all(13.h),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.28),
                                  ),
                                  color: buttonColor1,
                                  borderRadius: BorderRadius.circular(40.r),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      "Continue",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Gap(10.w),
                                    Container(
                                      height: 36.h,
                                      width: 36.w,
                                      decoration: BoxDecoration(
                                        color: kRed,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        size: 15.sp,
                                        Icons.arrow_forward_ios_rounded,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (otpProvider.isLoading)
                Positioned.fill(
                  child: Container(
                    color: Colors.transparent,
                    child: Center(
                      child: Lottie.asset(
                        'assets/lottie/plane.json', // Your downloaded lottie json file path
                        width: 500.w,
                        height: 500.h,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
