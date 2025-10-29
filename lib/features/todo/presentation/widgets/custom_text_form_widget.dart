import 'package:flutter/material.dart';
import 'package:todo_scholar/core/constants/widgets/custom_button_widget.dart';
import 'package:todo_scholar/core/mesurment/reponsive_size.dart';
import 'package:todo_scholar/core/theme/app_color/app_color_extention.dart';
import 'package:todo_scholar/core/theme/text/app_text.dart';
import 'package:todo_scholar/core/utils/ui_utils.dart';

// class CustomTextFormWidget extends StatelessWidget {
//    CustomTextFormWidget({
//     super.key,
//     required this.projectNameController,
//     this.hintText,
//     this.maxline,
//     this.tittle,
//     this.minLine,
//     this.height,
//     this.validation,
//   });

//   final TextEditingController projectNameController;
//   final String? hintText;
//   final int? maxline;
//   final String? tittle;
//   final int? minLine;
//   final double? height;
//   String? Function(String?)? validation;
//   @override
//   Widget build(BuildContext context) {
//     return CustomButtonWidget(
//       padding: 15.rh(context),

//       color: context.whiteColor,
//       boxshadowColor: context.textblackColor.withValues(alpha: .06),
//       borderRadius: 18.rf(context),
//       height: height ?? 90.rh(context),
//       widget: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Uiutils.getTextWidget(
//             context,
//             tittle ?? 'Project Name',
//             textStyle: TextStyleType.extraSmallFaded,
//           ),
//           SizedBox(height: 15.rh(context)),
//           Flexible(
//             child: TextFormField(
//               maxLines: maxline ?? 1,
//               minLines: minLine ?? 1,
//               validator: validation,
//               controller: projectNameController,
//               autocorrect: true,
//               showCursor: true,
//               textCapitalization: TextCapitalization.sentences,
//               decoration: InputDecoration(
//                 hintText: hintText ?? 'Enter Your project name',
//                 hintStyle: AppText.getStyle(
//                   context,
//                   TextStyleType.smallFaded,
//                   fontweight: FontWeight.w300,
//                 ),

//                 border: InputBorder.none,
//                 enabledBorder: InputBorder.none,
//                 focusedBorder: InputBorder.none,
//                 errorBorder: InputBorder.none,
//                 disabledBorder: InputBorder.none,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

class CustomTextFormWidget extends StatelessWidget {
  const CustomTextFormWidget({
    super.key,
    required this.controller,
    this.hintText,
    this.maxLines = 1,
    this.title,
    this.minLines = 1,
    this.height,
    this.validator,
    required this.focus,
  });
  final FocusNode focus;

  final TextEditingController controller;
  final String? hintText;
  final int maxLines;
  final int minLines;
  final String? title;
  final double? height;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    final textStyle = AppText.getStyle(
      context,
      TextStyleType.smallFaded,
      fontweight: FontWeight.w300,
    );

    return CustomButtonWidget(
      padding: 15.rh(context),
      color: context.whiteColor,
      boxshadowColor: context.textblackColor.withValues(alpha: .06),
      borderRadius: 18.rf(context),
      height: height ?? 90.rh(context),
      widget: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Uiutils.getTextWidget(
              context,
              title!,
              textStyle: TextStyleType.extraSmallFaded,
            ),
          if (title != null) SizedBox(height: 12.rh(context)),
          Expanded(
            child: TextFormField(

              focusNode: focus,
              controller: controller,
              maxLines: maxLines,
              minLines: minLines,
              validator: validator, 
              autocorrect: true,
              textCapitalization: TextCapitalization.sentences,
              style: AppText.getStyle(context, TextStyleType.smallRegular),
              decoration: InputDecoration(
                hintText: hintText ?? 'Enter your text',
                hintStyle: textStyle,
          
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                focusedErrorBorder: InputBorder.none,
                isDense: true, 
                contentPadding:
                    EdgeInsets.zero, 
              ),
            ),
          ),
        ],
      ),
    );
  }
}
