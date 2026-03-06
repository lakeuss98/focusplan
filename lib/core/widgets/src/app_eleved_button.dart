import 'package:flutter/material.dart';
import 'package:focusplan/core/utils/helpers.dart';

class CommonWidgets extends StatelessWidget {
  final Function()? press;
  final String text;
  late double? textHeight;
  final Color color;

  final BuildContext context;
  final double setHeight;
  final double setWidth;

  CommonWidgets({
    super.key,
    required Function()? this.press,
    required String this.text,
    double? this.textHeight,
    required Color this.color,
    Color? this.textColor,
    bool? this.enableBorders,
    double? this.roundedNumber,
    Widget? this.textLeftBrother,
    required BuildContext this.context,
    required this.setHeight,
    required this.setWidth,
  });
  final Color? textColor;
  final bool? enableBorders;
  final double? roundedNumber;
  final Widget? textLeftBrother;

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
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
          side: (enableBorders == null || !enableBorders!)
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
}
