import 'package:flutter/cupertino.dart';
import 'package:todo_scholar/core/constants/image_constants.dart';
import 'package:todo_scholar/core/constants/widgets/custom_button_widget.dart';
import 'package:todo_scholar/core/mesurment/reponsive_size.dart';
import 'package:todo_scholar/core/theme/app_color/app_color_extention.dart';
import 'package:todo_scholar/core/theme/text/app_text.dart';
import 'package:todo_scholar/core/utils/ui_utils.dart';
import 'package:todo_scholar/features/todo/domain/entities/todo_entity_model.dart';

class CustomDatePickerWidget extends StatelessWidget {
  const CustomDatePickerWidget({
    super.key,
    required this.selectedDate,
    required this.data,

    this.startDate = true,
  });

  final DateTime selectedDate;
  final TodoEntity data;

  final bool startDate;

  @override
  Widget build(BuildContext context) {
    return CustomButtonWidget(
      height: 70.rh(context),
      padding: 15.rh(context),
      onTap: () {
        Uiutils.showCupertinoDatePicker(
          context,
          Expanded(
            child: CupertinoDatePicker(
              mode: CupertinoDatePickerMode.date,
              initialDateTime: selectedDate,
              maximumDate: DateTime(2100),
              minimumDate: startDate
                  ? DateTime(DateTime.now().year)
                  : DateTime(2004), //change to the the stardate year
              onDateTimeChanged: (DateTime newDate) {},
            ),
          ),
        );
      },
      color: context.whiteColor,
      boxshadowColor: context.textblackColor.withValues(alpha: .1),
      borderRadius: 8.rf(context),
      widget: Row(
        children: [
          SizedBox(width: 26.rw(context)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Uiutils.getTextWidget(
                context,
                startDate ? 'Start Date' : 'End Date',
                textStyle: TextStyleType.veryExtraSmall,
                fw: FontWeight.w400,
              ),

              Uiutils.getTextWidget(
                context,
                Uiutils.formatIsoToDisplay(DateTime.now().toString()),

                // startDate
                //     ? Uiutils.formatIsoToDisplay(data.startDate.toString())
                //     : Uiutils.formatIsoToDisplay(data.endDate.toString()),
                // Uiutils.timeOfDayToString(data.shrpTime!),
                textStyle: TextStyleType.smallRegular,
                fs: 14.rf(context),
              ),
            ],
          ),
          Spacer(),
          Uiutils.getassetImage(
            ImageConstants.arrowdown,
            height: 24.rh(context),
            width: 24.rw(context),
          ),
        ],
      ),
    );
  }
}
