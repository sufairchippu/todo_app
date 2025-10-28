import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_scholar/core/mesurment/reponsive_size.dart';
import 'package:todo_scholar/core/theme/app_color/app_color_extention.dart';

enum TextStyleType {
  //24
  subHeading,
  //20
  mediumSemiBold,
  //14
  smallFaded,
  smallRegular,

  //12
  extraSmallFaded,

  //10
  veryExtraSmall,
}

class AppText {
  static TextStyle getStyle(
    BuildContext context,
    TextStyleType type, {
    Color? color,
    FontWeight? fontweight,
    double? fontSize,
  }) {
    final defaultzColor = color ?? context.textblackColor;

    TextStyle buildStyle({
      required double size,
      required FontWeight fw,
      required Color clr,
    }) {
      return GoogleFonts.lexendDeca(
        textStyle: TextStyle(
          fontWeight: fw,
          fontSize: size.rf(context),
          color: clr,
        ),
      );
    }

    switch (type) {
      case TextStyleType.subHeading:
        return buildStyle(
          size: fontSize ?? 24.rf(context),
          fw: fontweight ?? FontWeight.bold,
          clr: defaultzColor,
        );

      case TextStyleType.smallFaded:
        return buildStyle(
          size: fontSize ?? 14.rf(context),
          fw: fontweight ?? FontWeight.w500,
          clr: context.textGreyColor,
        );

      case TextStyleType.mediumSemiBold:
        return buildStyle(
          size: fontSize ?? 20.rf(context),
          fw: fontweight ?? FontWeight.w900,
          clr: defaultzColor,
        );

      case TextStyleType.smallRegular:
        return buildStyle(
          size: fontSize ?? 14.rf(context),
          fw: fontweight ?? FontWeight.w600,
          clr: defaultzColor,
        );

      case TextStyleType.extraSmallFaded:
        return buildStyle(
          size: fontSize ?? 12.rf(context),
          fw: fontweight ?? FontWeight.w600,
          clr: context.textGreyColor,
        );

      case TextStyleType.veryExtraSmall:
        return buildStyle(
          size: fontSize ?? 10.rf(context),
          fw: fontweight ?? FontWeight.bold,
          clr: defaultzColor,
        );
    }
  }
}
