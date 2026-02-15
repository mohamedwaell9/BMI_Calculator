import 'package:bmi_app/colors.dart';
import 'package:bmi_app/widgits/main_button.dart';
import 'package:flutter/material.dart';

class Resultscreen extends StatelessWidget {
  const Resultscreen({super.key, required this.result});

  final double result;

  getCategory(){
    if (result<18.5){
      return "Underweight" ;
    }
    else if(result<25&&result>18.5){
      return "Normal";
    }
    else if(result<30&&result>25){
      return "Overweight";
    }
    else{
      return "so Overweight";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Appcolor.bgcolor,
        foregroundColor: Appcolor.whiteclor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 100,
                child: Text(
                  "Your result",
                  style: TextStyle(
                    color: Appcolor.whiteclor,
                    fontSize: 35,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Appcolor.secondary,
                  ),
                  child: Expanded(
                    child: Column(
                      children: [
                        Expanded(
                          child: Text(
                            getCategory(),
                            style: TextStyle(
                              color: const Color.fromARGB(232, 91, 243, 134),
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            (result.toStringAsFixed(2)),
                            style: TextStyle(
                              color: Appcolor.whiteclor,
                              fontSize: 90,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Text(
                          "Your body weight is absolutely normal, Good job.",
                          style: TextStyle(
                            color: Appcolor.whiteclor,
                            fontSize: 17,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              //Button
              mainButton(height: 100, title: "Recalculate", onTap: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
