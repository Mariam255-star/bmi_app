import 'package:bmi_app/core/functions/navigation.dart';
import 'package:bmi_app/features/home/result_screen.dart';
import 'package:flutter/material.dart';
import 'package:bmi_app/core/utils/colors.dart';
import 'package:bmi_app/core/utils/text_styles.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isMale = true;
  double height = 150;
  int weight = 60;
  int age = 26;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: Text(
          'BMI Calculator',
          style: TextStyle(
            color: AppColors.fontColor,
          ),
        ),
        backgroundColor: AppColors.greyColor,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        isMale = true;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isMale
                            ? AppColors.primaryColor
                            : AppColors.greyColor,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.male,
                            size: 80,
                            color: AppColors.fontColor,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Male',
                            style: TextStyles.bodyStyle(
                              fontSize: 20,
                              color: AppColors.fontColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        isMale = false;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: !isMale
                            ? AppColors.primaryColor
                            : AppColors.greyColor,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.female,
                            size: 80,
                            color: AppColors.fontColor,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Female',
                            style: TextStyles.bodyStyle(
                              color: AppColors.fontColor,
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.greyColor,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Height',
                    style: TextStyles.bodyStyle(
                        color: AppColors.fontColor, fontSize: 20),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        "${height.toInt()}",
                        style: TextStyles.bodyStyle(
                          color: AppColors.fontColor,
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'cm',
                        style: TextStyles.bodyStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                  Slider(
                    value: height,
                    min: 100,
                    max: 220,
                    activeColor: AppColors.primaryColor,
                    inactiveColor: Colors.white,
                    onChanged: (value) {
                      setState(() {
                        height = value;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.greyColor,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Weight',
                          style: TextStyles.bodyStyle(
                            color: AppColors.fontColor,
                            fontSize: 20,
                          ),
                        ),
                        Text(
                          '$weight',
                          style: TextStyles.bodyStyle(
                            color: AppColors.fontColor,
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            FloatingActionButton(
                              heroTag: 'W-',
                              mini: true,
                              backgroundColor: AppColors.primaryColor,
                              onPressed: () {
                                setState(() {
                                  if (weight > 1) weight--;
                                });
                              },
                              child: Icon(
                                Icons.remove,
                                color: AppColors.fontColor,
                              ),
                            ),
                            const SizedBox(width: 10),
                            FloatingActionButton(
                              heroTag: 'W+',
                              mini: true,
                              backgroundColor: AppColors.primaryColor,
                              onPressed: () {
                                setState(() {
                                  weight++;
                                });
                              },
                              child: Icon(
                                Icons.add,
                                color: AppColors.fontColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.greyColor,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Age',
                          style: TextStyles.bodyStyle(
                            color: AppColors.fontColor,
                            fontSize: 20,
                          ),
                        ),
                        Text(
                          '$age',
                          style: TextStyles.bodyStyle(
                            color: AppColors.fontColor,
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            FloatingActionButton(
                              heroTag: 'A-',
                              mini: true,
                              backgroundColor: AppColors.primaryColor,
                              onPressed: () {
                                setState(() {
                                  if (age > 1) age--;
                                });
                              },
                              child: Icon(
                                Icons.remove,
                                color: AppColors.fontColor,
                              ),
                            ),
                            const SizedBox(width: 10),
                            FloatingActionButton(
                              heroTag: 'A+',
                              mini: true,
                              backgroundColor: AppColors.primaryColor,
                              onPressed: () {
                                setState(() {
                                  age++;
                                });
                              },
                              child: Icon(
                                Icons.add,
                                color: AppColors.fontColor,
                              ),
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

          // زرار الحساب
          SizedBox(
            width: double.infinity,
            height: 60,
            child: MaterialButton(
              color: AppColors.primaryColor,
              onPressed: () {
                double bmi = weight / ((height / 100) * (height / 100));
                // استخدام الدالة اللي أنتي عملتيها
                pushTo(context, ResultScreen(bmi: bmi));
              },
              child: Text(
                'Calculate',
                style: TextStyles.bodyStyle(
                  color: AppColors.fontColor,
                  fontSize: 22,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
