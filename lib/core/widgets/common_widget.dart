import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../styles/app_colors.dart';
import '../utils/helpers.dart';

class CommonWidgets {
  final AppColors appColors = new AppColors();

  static ElevatedButton commonButton({
    required Function()? press,
    required String text,
    double? textHeight,
    required Color color,
    Color? textColor,
    bool? enableBorders,
    double? roundedNumber,
    Widget? textLeftBrother,
    required BuildContext context,
    required double setHeight,
    required double setWidth,
  }) {
    return ElevatedButton(
      onPressed: press,
      style: ElevatedButton.styleFrom(
        minimumSize: Size(
          getWidth(setWidth, context),
          getHeight(setHeight, context),
        ),
        maximumSize: Size(
          getWidth(setWidth, context),
          getHeight(setHeight, context),
        ),
        shape: RoundedRectangleBorder(
          side: (enableBorders == null || !enableBorders)
              ? BorderSide.none
              : const BorderSide(width: 1, color: Colors.black),
          borderRadius: BorderRadius.circular(roundedNumber ?? 12),
        ),
        backgroundColor: color,
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          children: [
            textLeftBrother ?? const SizedBox(),
            Text(
              text,
              style: TextStyle(
                fontSize: getHeight(textHeight ?? 12, context),
                // fontWeight: FontWeight.bold,
                color: textColor ?? Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static CachedNetworkImage renderImage({
    required String imagePath,
    double? height,
    double? width,
    BoxFit? fitMode,
    required BuildContext context,
  }) {
    return CachedNetworkImage(
      imageUrl: imagePath,
      height: height == null ? null : getHeight(height, context),
      width: width == null ? double.infinity : getWidth(width, context),
      fit: fitMode ?? BoxFit.cover,
      progressIndicatorBuilder: (context, url, progress) {
        return Container(
          height: height == null
              ? getHeight(300, context)
              : getHeight(height, context),
          width: width == null ? double.infinity : getWidth(width, context),
          color: Colors.grey.withOpacity(0.1),
        );
      },
      errorWidget: (_, __, ___) => Center(
        child: Container(
          height: height == null
              ? getHeight(300, context)
              : getHeight(height, context),
          width: width == null ? double.infinity : getWidth(width, context),
          color: Colors.grey.withOpacity(0.1),
          alignment: Alignment.center,
          child: Icon(
            Icons.image_not_supported_outlined,
            size: getHeight(35, context),
            color: AppColors.danger(context),
          ),
        ),
      ),
    );
  }

  static Future<dynamic> displayDialog({
    required BuildContext context,
    required String image,
    double? imageSize,
    Color? imageColor,
    required String text,
  }) {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: SizedBox(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  image,
                  height: getHeight(imageSize ?? 150, context),
                  width: getWidth(imageSize ?? 150, context),
                  color: imageColor,
                ),
                SizedBox(height: getHeight(10, context)),
                Text(
                  text,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(fontSize: getHeight(13, context)),
                ),
                SizedBox(height: getHeight(10, context)),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(
                    'OK',
                    style: GoogleFonts.poppins(
                      fontSize: getHeight(13, context),
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason>
  displayScaffoldMessenger({
    required BuildContext context,
    required String content,
    required String type,
    int? time,
  }) {
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: time ?? 5),
        backgroundColor: type == 'success'
            ? AppColors.accent(context)
            : AppColors.danger(context),
        content: Container(
          padding: EdgeInsets.symmetric(
            vertical: getHeight(7, context),
            horizontal: getWidth(7, context),
          ),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
          child: Row(
            children: [
              Icon(
                type == "success"
                    ? Icons.done_all_outlined
                    : Icons.error_outline_outlined,
                size: getHeight(24, context),
                color: Colors.white,
              ),
              SizedBox(width: getWidth(10, context)),
              SizedBox(
                width: getWidth(300, context),
                child: Text(
                  content,
                  style: GoogleFonts.poppins(
                    fontSize: getHeight(13, context),
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Future<DateTime?> datePicker(BuildContext context) async {
    return await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: ThemeData().copyWith(
          colorScheme: ColorScheme.dark(
            primary: AppColors.accent(context),
            // onPrimary: Colors.white,
            // surface: const Color(0xff121212),
            // onSurface: Colors.white,
          ),
        ),
        child: child!,
      ),
    );
  }

  static Future<dynamic> bottomSheet({
    required BuildContext context,
    Widget? sheetBody,
  }) {
    return showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          top: getHeight(20, context),
          right: getWidth(20, context),
          left: getWidth(20, context),
        ),
        child: sheetBody,
      ),
    );
  }

  static Widget gridCard({
    required BuildContext context,
    required Widget centerWidget,
    Widget? centerSubWidget,
    required Widget bottomContainerText,
    required Color bottomContainerColor,
    required void Function() onPress,
  }) {
    return GestureDetector(
      onTap: onPress,
      child: Container(
        width: getWidth(190, context),
        padding: EdgeInsets.only(top: getHeight(27, context)),
        decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(width: 0.5, color: Colors.grey),
        ),
        alignment: Alignment.center,
        child: Column(
          children: [
            centerWidget,
            if (centerSubWidget != null) centerSubWidget,
            SizedBox(height: getHeight(17.96, context)),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: getHeight(10, context)),
              decoration: BoxDecoration(
                color: bottomContainerColor,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                ),
              ),
              alignment: Alignment.center,
              child: bottomContainerText,
            ),
          ],
        ),
      ),
    );
  }
}
