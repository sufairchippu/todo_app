import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_scholar/core/constants/app_constants.dart';
import 'package:todo_scholar/core/constants/image_constants.dart';
import 'package:todo_scholar/core/constants/widgets/custom_button_widget.dart';
import 'package:todo_scholar/core/mesurment/reponsive_size.dart';
import 'package:todo_scholar/core/router/route_names.dart';
import 'package:todo_scholar/core/theme/app_color/app_color_extention.dart';
import 'package:todo_scholar/core/theme/text/app_text.dart';
import 'package:todo_scholar/core/utils/ui_utils.dart';
import 'package:todo_scholar/features/onboarding/presentation/onboarding_screen.dart';
import 'package:todo_scholar/features/todo/presentation/providers/todo/todo_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TodoBloc>().add(LoadTodos());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.whiteColor,
      floatingActionButton: FloatingActionButton(
        backgroundColor: context.primaryColor,
        onPressed: () {
          context.pushNamed(RouteNames.addTask);
        },
        child: Icon(
          CupertinoIcons.add,
          size: 26.rf(context),
          fontWeight: FontWeight.w600,color: context.whiteColor,
        ),
      ),
      body: Stack(
        children: [
                  Positioned(
          left: 10.rw(context),
          top: 150.rh(context),
          child: const FadedCircleWidget(color: Color(0xFF46BDF0)),
        ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.rw(context)),
              child: Column(
                spacing: 12.rh(context),
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAppbar(context),
                  SizedBox(height: 10.rh(context)),
                  Row(
                    children: [
                      Uiutils.getTextWidget(
                        context,
                        'Task  To do ',
                        textStyle: TextStyleType.mediumSemiBold,
                        fw: FontWeight.w600,
                      ),
                      SizedBox(width: 30.rw(context)),
                      CustomButtonWidget(
                        padding: 0,
                        widget: Uiutils.getTextWidget(
                          context,
                          '4',
                          fs: 12.rf(context),
                        ),
                        color: const Color(0xFFEEE9FF),
                        // boxShape: BoxShape.circle,
                        borderRadius: 100,
                        height: 25.rh(context),
                        width: 29.rw(context),
                      ),
                    ],
                  ),
          
                  Expanded(
                    child: ListView.builder(
                      physics: AlwaysScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: 10,
                      itemBuilder: (context, index) {
                        return CustomButtonWidget(
                          borderRadius: 12.rf(context),
                          bottom: 10.rh(context),
                          color: context.whiteColor,
                          boxshadowColor: context.textblackColor.withValues(
                            alpha: .1,
                          ),
                          height: 70.rh(context),
          
                          widget: Row(
                            spacing: 12.rw(context),
                            children: [
                              CustomButtonWidget(
                                padding: 0,
                                borderRadius: 8.rf(context),
                                color: AppConstants.todoiColorList[index % 4]
                                    .withValues(alpha: .3),
                                height: 38.rh(context),
                                width: 40.rw(context),
                                widget: Uiutils.getassetImage(
                                  height: 25.rh(context),
                                  width: 25.rw(context),
                                  AppConstants.todoIconList[index % 3],
                                  color: AppConstants.todoiColorList[index % 4],
                                ),
                              ),
          
                              Uiutils.getTextWidget(
                                context,
                                'topic name$index',
                                textStyle: TextStyleType.smallRegular,
          
                                fw: FontWeight.w500,
                              ),
                            ],
                          ),
                          onTap: () {
                            context.pushNamed(RouteNames.taskView);
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  //!aapbar
  Padding _buildAppbar(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.rw(context)),
      child: Row(
        spacing: 18.rw(context),
        children: [
          Container(
            height: 50.rh(context),
            width: 50.rw(context),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage(ImageConstants.profile),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Uiutils.getTextWidget(
                context,
                'Hello!',
                textStyle: TextStyleType.smallRegular,
                fw: FontWeight.w300,
              ),
              Uiutils.getTextWidget(
                context,
                'Livia Vaccaro',
                textStyle: TextStyleType.mediumSemiBold,
                fw: FontWeight.w600,
              ),
            ],
          ),
          const Spacer(),
          //using stck we can setup notification purple dot
          Uiutils.getassetImage(
            ImageConstants.notification,
            height: 30.rh(context),
            width: 30.rw(context),
          ),
        ],
      ),
    );
  }
}
