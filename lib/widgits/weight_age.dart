import 'package:bmi_app/colors.dart';
import 'package:flutter/material.dart';


class weightAndage extends StatelessWidget {
  const weightAndage( {
    super.key, required this.title, required this.value, required this.onAdd, required this.onRemove,
  });
  final String title;
  final int value;
  final Function() onAdd;
  final Function() onRemove;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        color: Appcolor.secondary,
        child: Row(
          
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: Appcolor.graycolor,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      value.toString(),
                      style: TextStyle(
                        color: Appcolor.whiteclor,
                        fontWeight: FontWeight.w900,
                        fontSize: 40,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          style: IconButton.styleFrom(
                            backgroundColor: Appcolor.graycolor,
                            foregroundColor: Appcolor.whiteclor,
                          ),
                          onPressed: () {onAdd();},
                          icon: Icon(Icons.add, size: 23),
                        ),
                        IconButton(
                          style: IconButton.styleFrom(
                            backgroundColor: Appcolor.graycolor,
                            foregroundColor: Appcolor.whiteclor,
                          ),
                          onPressed: () {onRemove();},
                          icon: Icon(Icons.remove, size: 23),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
