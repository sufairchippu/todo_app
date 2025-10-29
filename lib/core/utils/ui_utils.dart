import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:todo_scholar/core/mesurment/reponsive_size.dart';
import 'package:todo_scholar/core/theme/app_color/app_color_extention.dart';
import 'package:todo_scholar/core/theme/text/app_text.dart';

class Uiutils {
  static SvgPicture getSvg(
    String assetName, {
    ColorFilter? color,
    double? height,
    double? width,
    BoxFit? boxfit,
  }) {
    return SvgPicture.asset(
      assetName,
      fit: boxfit ?? BoxFit.contain,
      height: height ?? 100,
      width: width ?? 60,
      colorFilter: color,
    );
  }

  static Image getassetImage(
    String assetName, {

    double? height,
    double? width,
    BoxFit? boxfit,
    Color? color,
  }) {
    return Image.asset(
      color: color,
      assetName,
      fit: boxfit ?? BoxFit.contain,
      height: height ?? 100,
      width: width ?? 60,
    );
  }

  static Image getNetworkImage(
    String assetName, {

    double? height,
    double? width,
    BoxFit? boxfit,
  }) {
    return Image.network(
      assetName,
      fit: boxfit ?? BoxFit.cover,
      height: height ?? 100,
      width: width ?? 60,
    );
  }

  static Text getTextWidget(
    BuildContext context,
    String title, {
    int? maxline,
    TextOverflow? overFlow,
    Color? color,
    double? fs,
    FontWeight? fw,
    TextStyleType? textStyle,
    TextAlign? textalignment,
  }) {
    return Text(
      title,
      style: AppText.getStyle(
        color: color,
        fontSize: fs,
        fontweight: fw,
        context,
        textStyle ?? TextStyleType.smallRegular,
      ),
      textAlign: textalignment ?? TextAlign.center,
      maxLines: maxline,

      overflow: overFlow ?? TextOverflow.ellipsis,
    );
  }

  static DateTime parseBackendDate(String dateString) {
    final parts = dateString.split(' ');
    final dateParts = parts[0].split('/');
    final timeParts = parts[1].split(':');

    return DateTime(
      int.parse(dateParts[2]), // year
      int.parse(dateParts[1]), // month
      int.parse(dateParts[0]), // day
      int.parse(timeParts[0]), // hour
      int.parse(timeParts[1]), // minute
      int.parse(timeParts[2]), // second
    );
  }

  //! converter data
static String formatDateTimeToTime(DateTime dateTime) {
    // Format: Hour (h), Minute (mm), AM/PM (a) - for 12-hour clock.
    final formatted = DateFormat('h:mm a').format(dateTime);
    return formatted;
  }
  //*. 2022-05-01T00:00:00.000. => 01.marr ,2023
  static String formatIsoToDisplay(String isoString) {
    final date = DateTime.parse(isoString);
    final formatted = DateFormat('dd, MMM, yyyy').format(date);
    return formatted;
  }
  //*.   01.marr ,2023=>. 2022-05-01T00:00:00.000.

  static DateTime parseDisplayToIso(String dateString) {
    final date = DateFormat('dd, MMM, yyyy').parse(dateString);
    return date;
  }

  //* Convert TimeOfDay → String ("HH:mm:ss")
  static String timeOfDayToString(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  // Convert String ("HH:mm:ss") → TimeOfDay
  static TimeOfDay stringToTimeOfDay(String timeString) {
    final parts = timeString.split(':');
    return TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
  }
  //use .format(context);

  //
  static void showSnackBar(
    BuildContext context,
    String message, {
    Color backgroundColor = Colors.green,
    int durationSeconds = 2,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        padding: EdgeInsets.all(10.rf(context)),
        content: Uiutils.getTextWidget(
          color: context.whiteColor,
          context,
          message,
          textStyle: TextStyleType.extraSmallFaded,
        ),
        backgroundColor: backgroundColor,
        duration: Duration(seconds: durationSeconds),
      ),
    );
  }

  static void showCupertinoDatePicker(BuildContext context, Widget child) {
    showCupertinoModalPopup(
      context: context,
      builder: (_) => Container(
        height: 300,
        color: CupertinoColors.systemBackground.resolveFrom(context),
        child: Column(
          children: [
            // Done button row
            SizedBox(
              height: 50,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CupertinoButton(
                    child: const Text('Done'),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            child,
          ],
        ),
      ),
    );
  }
}
