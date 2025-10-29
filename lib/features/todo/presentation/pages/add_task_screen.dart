import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_scholar/core/constants/image_constants.dart';
import 'package:todo_scholar/core/constants/svg_constants.dart';
import 'package:todo_scholar/core/constants/widgets/custom_button_widget.dart';
import 'package:todo_scholar/core/mesurment/reponsive_size.dart';
import 'package:todo_scholar/core/theme/app_color/app_color_extention.dart';
import 'package:todo_scholar/core/theme/text/app_text.dart';
import 'package:todo_scholar/core/utils/ui_utils.dart';
import 'package:todo_scholar/features/onboarding/presentation/onboarding_screen.dart';
import 'package:todo_scholar/features/todo/domain/entities/todo_entity_model.dart';
import 'package:todo_scholar/features/todo/presentation/providers/date_picker/date_picker_bloc.dart';
import 'package:todo_scholar/features/todo/presentation/providers/date_picker/date_picker_event.dart';
import 'package:todo_scholar/features/todo/presentation/providers/date_picker/date_picker_state.dart';
import 'package:todo_scholar/features/todo/presentation/providers/todo/todo_bloc.dart';
import 'package:todo_scholar/features/todo/presentation/widgets/custom_date_picker_widget.dart';
import 'package:todo_scholar/features/todo/presentation/widgets/custom_text_form_widget.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key, this.itemId});
  final String? itemId;
  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController projectNameController = TextEditingController();
  final TextEditingController descriptinController = TextEditingController();

  final FocusNode _focusProject = FocusNode();
  final FocusNode _focussedciption = FocusNode();
  @override
  void initState() {
    super.initState();
    if (widget.itemId != null && widget.itemId!.isNotEmpty) {
      // fetchdat from id for update the todo
    }
  }

  @override
  void dispose() {
    projectNameController.dispose();
    descriptinController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    GlobalKey<FormState> formKey = GlobalKey<FormState>();

    // final state = context.read<AddTaskBloc>().state;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: context.whiteColor,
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

                  child: SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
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
                            const Spacer(),
                            Uiutils.getTextWidget(context, 'Add Task'),
                            const Spacer(),
                            Uiutils.getassetImage(
                              ImageConstants.notification,
                              height: 30.rh(context),
                              width: 30.rw(context),
                            ),
                          ],
                        ),
                        // SizedBox(height: 2.rh(context)),
                        CustomTextFormWidget(
                          focus: _focusProject,
                          height: 100.rh(context),
                          title: "Task Name",
                          hintText: 'Enter task title',
                          controller: projectNameController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a task name';
                            }
                            return null;
                          },
                        ),

                        CustomTextFormWidget(
                          focus: _focussedciption,
                          title: "Describtion",
                          height: 200.rh(context),
                          controller: descriptinController,
                          hintText: 'Describe the thing to do',
                          maxLines: 4,
                        ),
                        BlocBuilder<AddTaskBloc, AddTaskState>(
                          builder: (context, state) {
                            return Column(
                              spacing: 10.rh(context),
                              children: [
                                CustomDatePickerWidget(
                                  strtDate: state.startDate ?? DateTime.now(),
                                  selectedDate:
                                      state.startDate ?? DateTime.now(),
                                  ondataChanged: (newdate) {
                                    context.read<AddTaskBloc>().add(
                                      StartDateSelected(newdate),
                                    );
                                  },
                                  isStartDate: true,
                                ),
                                CustomDatePickerWidget(
                                  strtDate: state.startDate ?? DateTime.now(),
                                  ondataChanged: (newdate) {
                                    context.read<AddTaskBloc>().add(
                                      EndDateSelected(newdate),
                                    );
                                  },
                                  isStartDate: false,
                                  selectedDate: state.endDate ?? DateTime.now(),
                                ),
                                SizedBox(height: 10.rh(context)),
                                CustomButtonWidget(
                                  color: context.primaryColor,
                                  titile: 'Add Task',
                                  textStyle: TextStyleType.mediumSemiBold,
                                  textColor: context.whiteColor,
                                  borderRadius: 12.rf(context),
                                  onTap: () {
                                    if (formKey.currentState!.validate()) {
                                      try {
                                        final todo = TodoEntity(
                                          id: DateTime.timestamp().toString(),
                                          title: projectNameController.text
                                              .trim(),
                                          isCompleted: false,
                                          createdAt: DateTime.now(),
                                          description: descriptinController.text
                                              .trim(),
                                          endDate: state.endDate,
                                          // shrpTime:
                                          startDate: state.startDate,
                                        );

                                        context.read<TodoBloc>().add(
                                          AddTodoEvent(todo),
                                        );
                                        context.pop();
                                        Uiutils.showSnackBar(
                                          context,
                                          'Succesfully Added Tasc',
                                        );
                                      } catch (e) {
                                        print(" $e ------------------");
                                        Uiutils.showSnackBar(
                                          context,
                                          'Faailed Task creation ,Try again!,$e',
                                          backgroundColor: Colors.red,
                                        );
                                      }
                                    } else {
                                      Uiutils.showSnackBar(
                                        context,
                                        'enter Task name!,',
                                        backgroundColor: Colors.red,
                                      );
                                    }
                                  },
                                ),
                              ],
                            );
                          },
                        ),

                        // SizedBox(),
                        // Spacer(),
                      ],
                    ),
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
