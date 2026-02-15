import 'package:bmi_app/page/resultScreen.dart';
import 'package:bmi_app/widgits/gender_card.dart';
import 'package:bmi_app/widgits/main_button.dart';
import 'package:bmi_app/widgits/weight_age.dart';
import 'package:flutter/material.dart';
import '../colors.dart';

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});
  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  int weight = 65;
  int age = 24;
  int height = 170;
  bool isMale = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Appcolor.bgcolor,
        title: Text(
          "BMI Calculator",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(15),
        child: Column(
          spacing: 10,
          children: [
            //male and female
            Expanded(
              child: Row(
                spacing: 10,
                children: [
                  GenderCard(
                    onTap: () {
                      setState(() {
                        isMale = true;
                      });
                    },
                    title: "Male",
                    icon: Icons.male,
                    color: isMale ? Appcolor.primarycolor : Appcolor.secondary,
                  ),
                  GenderCard(
                    onTap: () {
                      setState(() {
                        isMale = false;
                      });
                    },
                    title: "Female",
                    icon: Icons.female,
                    color: !isMale ? Appcolor.primarycolor : Appcolor.secondary,
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Appcolor.secondary,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Height",
                      style: TextStyle(color: Appcolor.graycolor, fontSize: 12),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          height.toString(),
                          style: TextStyle(
                            color: Appcolor.whiteclor,
                            fontSize: 40,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          "cm",
                          style: TextStyle(
                            color: Appcolor.graycolor,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      value: height.toDouble(),
                      min: 80,
                      max: 220,
                      onChanged: (value) {
                        setState(() {
                          height = value.toInt();
                        });
                      },
                      activeColor: Appcolor.primarycolor,
                      inactiveColor: Appcolor.graycolor,
                    ),
                  ],
                ),
              ),
            ),
            //weight and age
            Expanded(
              child: Row(
                spacing: 10,
                children: [
                  weightAndage(
                    title: "Weight",
                    value: weight,
                    onAdd: () {
                      setState(() {
                        weight++;
                      });
                    },
                    onRemove: () {
                      setState(() {
                        weight--;
                      });
                    },
                  ),
                  weightAndage(
                    title: "Age",
                    value: age,
                    onAdd: () {
                      setState(() {
                        age++;
                      });
                    },
                    onRemove: () {
                      setState(() {
                        age--;
                      });
                    },
                  ),
                ],
              ),
            ),
            //button
            mainButton(
              height: 50,
              title: "Calculate",
              onTap: () {
                double result = weight / (height * height * 0.0001);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Resultscreen(result: result,),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
