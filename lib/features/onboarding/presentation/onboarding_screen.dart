import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_scholar/core/constants/image_constants.dart';
import 'package:todo_scholar/core/constants/svg_constants.dart';
import 'package:todo_scholar/core/constants/widgets/custom_button_widget.dart';
import 'package:todo_scholar/core/mesurment/reponsive_size.dart';
import 'package:todo_scholar/core/router/route_names.dart';
import 'package:todo_scholar/core/theme/app_color/app_color_extention.dart';
import 'package:todo_scholar/core/theme/text/app_text.dart';
import 'package:todo_scholar/core/utils/ui_utils.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.whiteColor,

      body: Column(
        children: [
          SizedBox(height: 550.rh(context), child: _buildArrangedArea(context)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 42.rw(context)),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Spacer(),
                Uiutils.getTextWidget(
                  context,
                  'Task Management & To-Do List ',
                  maxline: 3,
                  textStyle: TextStyleType.subHeading,
                ),
                SizedBox(height: 25.rh(context)),

                Uiutils.getTextWidget(
                  context,
                  'This productive tool is designed to help you better manage your task project-wise conveniently!',
                  maxline: 3,
                  textStyle: TextStyleType.smallFaded,
                  overFlow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 50.rh(context)),
                CustomButtonWidget(
                  borderRadius: 12.rf(context),
                  color: context.primaryColor,
                  widget: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(),
                      Uiutils.getTextWidget(
                        context,
                        'Let Start',
                        color: context.whiteColor,
                        fw: FontWeight.w600,
                        textStyle: TextStyleType.mediumSemiBold,
                      ),
                      Padding(
                        padding: EdgeInsets.only(right: 10.rw(context)),
                        child: Uiutils.getSvg(
                          SvgConstants.arrow,
                          height: 26.rh(context),
                          width: 26.rw(context),
                        ),
                      ),
                    ],
                  ),
                  onTap: () {
                    context.pushReplacement(RouteNames.home);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  //! stack area
  Stack _buildArrangedArea(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Faded circles background
        Positioned(
          left: 0,
          top: 200.rh(context),
          child: const FadedCircleWidget(color: Color(0xFF46F080)),
        ),
        Positioned(
          right: 10.rw(context),
          top: 10.rh(context),
          child: const FadedCircleWidget(color: Color(0xFFEDF046)),
        ),
        Positioned(
          left: 150.rw(context),
          top: 450.rh(context),
          child: const FadedCircleWidget(color: Color(0xFF46BDF0)),
        ),
        Positioned(
          right: 0,
          top: 300.rh(context),
          child: const FadedCircleWidget(color: Color(0xFF2555FF)),
        ),

        Align(
          alignment: Alignment.center,
          child: Uiutils.getassetImage(
            ImageConstants.lady,
            height: 200.rh(context),
            width: 175.rw(context),
            boxfit: BoxFit.contain,
          ),
        ),

        Positioned(
          top: 100.rh(context),
          left: 140.rw(context),
          child: Uiutils.getassetImage(
            ImageConstants.clock,
            height: 50.rh(context),
            width: 40.rw(context),
            boxfit: BoxFit.contain,
          ),
        ),
        Positioned(
          top: 220.rh(context),
          left: 90.rw(context),
          child: Uiutils.getassetImage(
            ImageConstants.colorDisc,
            height: 26.rh(context),
            width: 24.rw(context),
            boxfit: BoxFit.contain,
          ),
        ),
        Positioned(
          bottom: 250.rh(context),
          right: 105.rw(context),
          child: Uiutils.getassetImage(
            ImageConstants.toolBars,
            height: 45.rh(context),
            width: 65.rw(context),
            boxfit: BoxFit.contain,
          ),
        ),
        Positioned(
          bottom: 180.rh(context),
          left: 56.rw(context),

          child: Uiutils.getassetImage(
            ImageConstants.flowerBottle,
            height: 60.rh(context),
            width: 40.rw(context),
            boxfit: BoxFit.contain,
          ),
        ),
        Positioned(
          bottom: 190.rh(context),
          left: 90.rw(context),
          child: Uiutils.getassetImage(
            ImageConstants.starBucksCoffe,
            height: 20.rh(context),
            width: 25.rw(context),
            boxfit: BoxFit.contain,
          ),
        ),
        Positioned(
          top: 170.rh(context),
          right: 100.rw(context),
          child: Uiutils.getassetImage(
            ImageConstants.calender,
            height: 26.rh(context),
            width: 35.rw(context),
            boxfit: BoxFit.contain,
          ),
        ),
        Positioned(
          top: 90.rh(context),
          right: 140.rw(context),
          child: CircleAvatar(
            backgroundColor: const Color(0xFF7FFCAA),
            radius: 2.rf(context),
          ),
        ),
        Positioned(
          top: 75.rh(context),
          left: 200.rw(context),
          child: CircleAvatar(
            backgroundColor: const Color(0xFFEAED2A),
            radius: 4.rf(context),
          ),
        ),
        Positioned(
          top: 140.rh(context),
          right: 120.rw(context),
          child: CircleAvatar(
            backgroundColor: const Color(0xFFA4E7F9),
            radius: 4.rf(context),
          ),
        ),
        Positioned(
          bottom: 100.rh(context),
          left: 230.rw(context),
          child: CircleAvatar(
            backgroundColor: const Color(0xFFFFD7E4),
            radius: 2.rf(context),
          ),
        ),
        Positioned(
          bottom: 120.rh(context),
          left: 170.rw(context),
          child: CircleAvatar(
            backgroundColor: const Color(0xFF92DEFF),
            radius: 4.rf(context),
          ),
        ),
        Positioned(
          bottom: 155.rh(context),
          right: 160.rw(context),
          child: CircleAvatar(
            backgroundColor: const Color(0xFFBE9FFF),
            radius: 4.rf(context),
          ),
        ),
      ],
    );
  }
}

class FadedCircleWidget extends StatelessWidget {
  const FadedCircleWidget({super.key, this.color});
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60.rh(context),
      width: 60.rw(context),
      decoration: BoxDecoration(
        // border: Border.all(
        //   color: context.pinkColor.withValues(
        //     alpha: 0.3,
        //   ), //, width:
        // ),
        boxShadow: [
          BoxShadow(
            color: (color ?? context.pinkColor).withValues(alpha: 0.15),
            blurRadius: 30.rf(context),
            spreadRadius: 30.rf(context),
          ),
        ],
      ),
    );
  }
}
