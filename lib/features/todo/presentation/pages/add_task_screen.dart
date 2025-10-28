
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_scholar/core/constants/image_constants.dart';
import 'package:todo_scholar/core/constants/svg_constants.dart';
import 'package:todo_scholar/core/constants/widgets/custom_button_widget.dart';
import 'package:todo_scholar/core/mesurment/reponsive_size.dart';
import 'package:todo_scholar/core/theme/app_color/app_color_extention.dart';
import 'package:todo_scholar/core/theme/text/app_text.dart';
import 'package:todo_scholar/core/utils/ui_utils.dart';
import 'package:todo_scholar/core/utils/validation.dart';
import 'package:todo_scholar/features/onboarding/presentation/onboarding_screen.dart';
import 'package:todo_scholar/features/todo/domain/entities/todo_entity_model.dart';
import 'package:todo_scholar/features/todo/presentation/widgets/custom_date_picker_widget.dart';
import 'package:todo_scholar/features/todo/presentation/widgets/custom_text_form_widget.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    GlobalKey<FormState> formKey = GlobalKey<FormState>();
    final TodoEntity data = TodoEntity(
      id: 'id',
      title: 'title',
      isCompleted: false,
      startDate: DateTime.now(),
      shrpTime: TimeOfDay(hour: 6, minute: 30),
      createdAt: DateTime.now(),
    );
    final TextEditingController projectNameController = TextEditingController();
    final TextEditingController descriptinController = TextEditingController();
    DateTime selectedDate = DateTime.now();
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            right: 10.rw(context),
            top: 10.rh(context),
            child: const FadedCircleWidget(color: Color(0xFFEDF046)),
          ),
          Positioned.fill(
            child: SafeArea(
              child: Form(
                key: formKey,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25.rw(context)),

                  child: Column(
                    spacing: 24.rh(context),
                    // crossAxisAlignment: CrossAxisAlignment.stretch,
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
                          Uiutils.getTextWidget(context, 'Add Task'),
                          Spacer(),
                          Uiutils.getassetImage(
                            ImageConstants.notification,
                            height: 30.rh(context),
                            width: 30.rw(context),
                          ),
                        ],
                      ),
                      // SizedBox(height: 2.rh(context)),
                      CustomTextFormWidget(
                        projectNameController: projectNameController,
                        validation: Validators.emptyValidator(),
                      ),

                      CustomTextFormWidget(
                        height: 200.rh(context),
                        projectNameController: descriptinController,
                        hintText: 'Describe the thing to do',
                        maxline: 4,
                        minLine: 3,
                      ),
                      CustomDatePickerWidget(
                        selectedDate: selectedDate,

                        startDate: true,
                        data: data,
                      ),
                      CustomDatePickerWidget(
                        startDate: false,
                        selectedDate: selectedDate,
                        data: data,
                      ),
                      CustomButtonWidget(
                        color: context.primaryColor,
                        titile: 'Add Task',
                        textStyle: TextStyleType.mediumSemiBold,
                        textColor: context.whiteColor,
                        borderRadius: 12.rf(context),
                        onTap: () {
                          if (formKey.currentState!.validate()) {
                            // final todo= TodoEntity(id: id, title: title, isCompleted: isCompleted, createdAt: createdAt)
                          }
                        },
                      ),
                      // SizedBox(),
                      Spacer(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
