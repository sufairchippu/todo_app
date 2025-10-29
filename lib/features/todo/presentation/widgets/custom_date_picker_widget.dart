import 'package:flutter/cupertino.dart';
import 'package:todo_scholar/core/constants/image_constants.dart';
import 'package:todo_scholar/core/constants/widgets/custom_button_widget.dart';
import 'package:todo_scholar/core/mesurment/reponsive_size.dart';
import 'package:todo_scholar/core/theme/app_color/app_color_extention.dart';
import 'package:todo_scholar/core/theme/text/app_text.dart';
import 'package:todo_scholar/core/utils/ui_utils.dart';


class CustomDatePickerWidget extends StatelessWidget {
  const CustomDatePickerWidget({
    super.key,
    required this.selectedDate,

    required this.strtDate,
    this.isStartDate = true,
    required this.ondataChanged,
  });
  final DateTime strtDate;

  final DateTime selectedDate;

  final void Function(DateTime) ondataChanged;
  final bool isStartDate;

  @override
  Widget build(BuildContext context) {
   DateTime safeInitialDateTime() {
  final now = DateTime.now();
  if (isStartDate) {
    final adjusted = selectedDate.isBefore(now) ? now : selectedDate;
    return adjusted;
  } else {
    // Ensure end >= start
    final adjusted = selectedDate.isBefore(strtDate) ? strtDate : selectedDate;
    return adjusted.add(const Duration(seconds: 1)); // ✅ add small buffer
  }
}

DateTime safeMinimumDate() {
  if (isStartDate) {
    return DateTime.now().subtract(const Duration(seconds: 1)); // ✅ slightly before
  } else {
    return strtDate.subtract(const Duration(seconds: 1)); // ✅ slightly before
  }
}

    return CustomButtonWidget(
      height: 90.rh(context),
      padding: 15.rh(context),
      onTap: () {
        Uiutils.showCupertinoDatePicker(
          context,
          Expanded(
            child: CupertinoDatePicker(
              mode: CupertinoDatePickerMode.date,
              initialDateTime: safeInitialDateTime(),
              minimumDate: safeMinimumDate(),
              onDateTimeChanged: ondataChanged,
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
                isStartDate ? 'Start Date' : 'End Date',
                textStyle: TextStyleType.veryExtraSmall,
                fw: FontWeight.w400,
              ),

              Uiutils.getTextWidget(
                context,
                Uiutils.formatIsoToDisplay(selectedDate.toString()),

                // startDate
                //     ? Uiutils.formatIsoToDisplay(data.startDate.toString())
                //     : Uiutils.formatIsoToDisplay(data.endDate.toString()),
                // Uiutils.timeOfDayToString(data.shrpTime!),
                textStyle: TextStyleType.smallRegular,
                fs: 14.rf(context),
              ),
            ],
          ),
          const Spacer(),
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
