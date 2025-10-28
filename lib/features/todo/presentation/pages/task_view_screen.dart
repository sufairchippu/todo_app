import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_scholar/core/constants/app_constants.dart';

import 'package:todo_scholar/core/constants/svg_constants.dart';
import 'package:todo_scholar/core/constants/widgets/custom_button_widget.dart';
import 'package:todo_scholar/core/mesurment/reponsive_size.dart';
import 'package:todo_scholar/core/theme/app_color/app_color_extention.dart';
import 'package:todo_scholar/core/theme/text/app_text.dart';
import 'package:todo_scholar/core/utils/ui_utils.dart';
import 'package:todo_scholar/features/onboarding/presentation/onboarding_screen.dart';
import 'package:todo_scholar/features/todo/domain/entities/todo_entity_model.dart';

class TaskViewScreen extends StatelessWidget {
  const TaskViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = TodoEntity(
      id: "id",
      title: "title",
      isCompleted: false,
      description:
          'kjghkjhgjgjmhfgkjgkuhgjkgh description hkjghkjghkjghmghkjghkhfjkghjhgkjhg',
      createdAt: DateTime.now(),
    );
    return Scaffold(
      backgroundColor: context.whiteColor,

      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              right: 10.rw(context),
              top: 100.rh(context),
              child: const FadedCircleWidget(color: Color(0xFFEDF046)),
            ),
            Positioned.fill(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.rw(context)),

                child: Column(
                  spacing: 12.rh(context),
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            context.pop();
                          },
                          child: Uiutils.getSvg(
                            SvgConstants.arrowLeft,
                            height: 26.rh(context),
                            width: 26.rw(context),
                          ),
                        ),
                        Spacer(),
                        Uiutils.getTextWidget(context, 'Todo Details'),
                        Spacer(),
                      ],
                    ),
                    CustomButtonWidget(
                      padding: 15.rf(context),
                      borderRadius: 12.rf(context),
                      bottom: 10.rh(context),
                      color: context.whiteColor,
                      boxshadowColor: context.textblackColor.withValues(
                        alpha: .1,
                      ),
                      height: 100.rh(context),
                      widget: Column(
                        spacing: 3.rh(context),
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Uiutils.getTextWidget(context, data.title),
                              Spacer(),
                              CustomButtonWidget(
                                padding: 0,
                                borderRadius: 8.rf(context),
                                color: AppConstants.todoiColorList[3]
                                    .withValues(alpha: .3),
                                height: 28.rh(context),
                                width: 32.rw(context),
                                widget: Uiutils.getassetImage(
                                  height: 20.rh(context),
                                  width: 20.rw(context),
                                  AppConstants.todoIconList[2],
                                  color: AppConstants.todoiColorList[3],
                                ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.only(right: 100.rw(context)),
                            child: Uiutils.getTextWidget(
                              context,
                              data.description ?? '',
                              overFlow: TextOverflow.ellipsis,
                              textStyle: TextStyleType.extraSmallFaded,
                            ),
                          ),

                          Row(
                            children: [
                              if (data.shrpTime != null)
                                Uiutils.getTextWidget(
                                  context,
                                  Uiutils.timeOfDayToString(data.shrpTime!),
                                ),
                              Spacer(),
                              CustomButtonWidget(
                                height: 15.rh(context),
                                width: 60.rw(context),
                                padding: 0,
                                fs: 8.rf(context),
                                fw: FontWeight.w500,
                                titile: data.isCompleted ? 'Done' : 'Pending',
                                textStyle: TextStyleType.veryExtraSmall,
                                color: data.isCompleted
                                    ? context.primaryColor.withValues(alpha: .3)
                                    : Colors.redAccent.withValues(alpha: .3),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
