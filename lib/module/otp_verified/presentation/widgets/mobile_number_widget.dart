import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:noviindus/module/otp_verified/presentation/provider/otp_provider.dart';
import 'package:provider/provider.dart';

class MobileNumberInput extends StatelessWidget {
  const MobileNumberInput({super.key});

  @override
  Widget build(BuildContext context) {
    final otpProvider = Provider.of<OtpProvider>(context);
    final borderColor = Colors.white.withOpacity(0.25);
    final bgColor = const Color(0xFF181818);
    const inputTextColor = Colors.white70;

    return Row(
      children: [
        // Country code dropdown container
        Container(
          width: 100.w,
          height: 56.h,
          padding: EdgeInsets.only(right: 20.w),
          decoration: BoxDecoration(
            border: Border.all(color: borderColor, width: 1.w),
            borderRadius: BorderRadius.circular(12.r),
            color: bgColor,
          ),
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsetsGeometry.only(left: 15.w, top: 15.h),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      isExpanded: true,
                      hint: Text(
                        '',
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.w500,
                          fontSize: 16.sp,
                          color: Colors.grey,
                        ),
                      ),
                      value: otpProvider.selectedCountryCode,
                      items: [
                        DropdownMenuItem(
                          value: '+91',
                          child: Text(
                            '+91',
                            style: TextStyle(
                              fontFamily: 'Montserrat',
                              fontWeight: FontWeight.w500,
                              fontSize: 16.sp,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        // Add more country codes if needed
                      ],
                      onChanged: (value) {
                        otpProvider.setSelectedCountryCode(value);
                      },
                      icon: SizedBox.shrink(),
                      dropdownColor: Colors.white,
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                        color: Colors.black,
                      ),
                      selectedItemBuilder: (BuildContext context) {
                        return otpProvider.selectedCountryCode == null
                            ? [
                                Text(
                                  'Select',
                                  style: TextStyle(
                                    fontFamily: 'Montserrat',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16.sp,
                                    color: Colors.white,
                                  ),
                                ),
                              ]
                            : [
                                Text(
                                  otpProvider.selectedCountryCode!,
                                  style: TextStyle(
                                    fontFamily: 'Montserrat',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16.sp,
                                    color: Colors.white,
                                  ),
                                ),
                              ];
                      },
                    ),
                  ),
                ),
              ),
              Icon(Icons.arrow_drop_down, color: Colors.white70),
            ],
          ),
        ),

        SizedBox(width: 12.w),

        // Phone number text field container
        Expanded(
          child: Container(
            height: 56.h,
            decoration: BoxDecoration(
              border: Border.all(color: borderColor, width: 1.w),
              borderRadius: BorderRadius.circular(12.r),
              color: bgColor,
            ),
            alignment: Alignment.centerLeft,
            child: TextField(
              controller: otpProvider.phoneController,
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.w400,
                fontSize: 16.sp,
                color: inputTextColor,
              ),
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10),
              ],

              decoration: InputDecoration(
                hintText: 'Enter Mobile Number',
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
                hintStyle: TextStyle(
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.w400,
                  fontSize: 16.sp,
                  color: inputTextColor,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
