import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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

import 'package:todo_scholar/features/todo/presentation/providers/single_todo/single_todo_bloc.dart';
import 'package:todo_scholar/features/todo/presentation/providers/todo/todo_bloc.dart';

class TaskViewScreen extends StatefulWidget {
  const TaskViewScreen({super.key, required this.itemId});
  final String itemId;

  @override
  State<TaskViewScreen> createState() => _TaskViewScreenState();
}

class _TaskViewScreenState extends State<TaskViewScreen> {
  @override
  void initState() {
    super.initState();
    log(widget.itemId);
    context.read<SingleTodoBloc>().add(LoadSingleTodo(widget.itemId));
  }

  @override
  Widget build(BuildContext context) {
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

                child: BlocBuilder<SingleTodoBloc, SingleTodoState>(
                  builder: (context, state) {
                    if (state is SingleTodoLoading) {
                      return Center(
                        child: CupertinoActivityIndicator(
                          radius: 18.rf(context),
                        ),
                      );
                    } else if (state is SingleTodoLoaded) {
                      final data = state.todo;
                      return Column(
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
                              const Spacer(),
                              Uiutils.getTextWidget(context, 'Todo Details'),
                              const Spacer(),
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
                            height: 115.rh(context),
                            widget: Column(
                              spacing: 3.rh(context),
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Uiutils.getTextWidget(context, data.title),
                                    const Spacer(),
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
                                  padding: EdgeInsets.only(
                                    right: 100.rw(context),
                                  ),
                                  child: Uiutils.getTextWidget(
                                    context,
                                    data.description ?? '',
                                    overFlow: TextOverflow.ellipsis,
                                    textStyle: TextStyleType.extraSmallFaded,
                                  ),
                                ),

                                Row(
                                  children: [
                                    //shrp tim e is the real postion
                                    ...[
                                      Icon(
                                        CupertinoIcons.clock_fill,
                                        size: 14.rf(context),
                                        color: context.primaryColor,
                                      ),
                                      SizedBox(width: 2.rw(context)),
                                      Uiutils.getTextWidget(
                                        context,
                                        color: context.primaryColor,
                                        Uiutils.formatDateTimeToTime(
                                          data.createdAt,
                                        ),
                                      ),
                                    ],
                                    const Spacer(),
                                    CustomButtonWidget(//function pending to do
                                      onTap: () {
                                        context.read<TodoBloc>().add(
                                          UpdateTodoEvent(
                                            TodoEntity(
                                              id: data.id,
                                              title: data.title,
                                              isCompleted: !data.isCompleted,
                                              createdAt: data.createdAt,
                                              description: data.description,
                                              endDate: data.endDate,
                                              shrpTime: data.shrpTime,
                                              startDate: data.startDate,
                                            ),
                                          ),
                                        );
                                      },
                                      height: 15.rh(context),
                                      width: 60.rw(context),
                                      padding: 0,
                                      fs: 8.rf(context),
                                      fw: FontWeight.w500,
                                      titile: data.isCompleted
                                          ? 'Done'
                                          : 'Pending',
                                      textStyle: TextStyleType.veryExtraSmall,
                                      color: data.isCompleted
                                          ? context.primaryColor.withValues(
                                              alpha: .3,
                                            )
                                          : Colors.redAccent.withValues(
                                              alpha: .3,
                                            ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    } else if (state is SingleTodoError) {
                      return Center(
                        child: Uiutils.getTextWidget(context, state.message),
                      );
                    } else {
                      return const SizedBox.shrink();
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
