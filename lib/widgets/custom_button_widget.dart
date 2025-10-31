import 'package:flutter/material.dart';

class CustomButtonWidget extends StatelessWidget {
  const CustomButtonWidget({
    super.key,
    this.title,
    this.color,
    this.height,
    this.width,
    this.onTap,
    this.shadowColor,
    this.icon,
    this.iscolorTextblue = true,
    this.textColor,
  });
  final String? title;

  final Color? color;
  final Color? textColor;
  final bool iscolorTextblue;
  final Color? shadowColor;
  final double? width;
  final double? height;
  final void Function()? onTap;
  final IconData? icon;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: onTap,
      child: Material(
        borderRadius: BorderRadius.circular(20),
        // shape: CircleBorder(),
        color: color ?? Colors.white,
        elevation: 10,
        shadowColor: shadowColor ?? Colors.black,
        child: Container(
          width: width ?? size.width * .18,
          height: height ?? size.height * .08,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            title ?? "",
            style: TextStyle(
              fontSize: 32,
              color: textColor ?? Colors.blue,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
