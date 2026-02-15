import 'package:bmi_app/colors.dart';
import 'package:flutter/material.dart';


class mainButton extends StatelessWidget {
  const mainButton({
    super.key, required this.onTap, required this.title, required this.height, 
  });
  final Function() onTap;
  final String title ;
  final int height ;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height.toDouble(),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Appcolor.primarycolor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: onTap,
        child: Text(
          title,
          style: TextStyle(
            color: Appcolor.whiteclor,
            fontSize: 18,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
