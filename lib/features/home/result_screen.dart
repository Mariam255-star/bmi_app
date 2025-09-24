import 'package:flutter/material.dart';
import 'package:bmi_app/core/utils/colors.dart';
import 'package:bmi_app/core/utils/text_styles.dart';

class ResultScreen extends StatelessWidget {
  final double bmi;

  const ResultScreen({super.key, required this.bmi});

  String getResultText() {
    if (bmi < 18.5) {
      return 'Underweight';
    } else if (bmi < 25) {
      return 'Normal';
    } else if (bmi < 30) {
      return 'Overweight';
    } else {
      return 'Obese';
    }
  }

  String getMessage() {
    if (bmi < 18.5) {
      return 'You are Underweight, Try to gain some weight.';
    } else if (bmi < 25) {
      return 'You Have a Normal Body Weight, Good Job.';
    } else if (bmi < 30) {
      return 'You are Overweight, Try to lose some weight.';
    } else {
      return 'You are Obese, Please consult a doctor.';
    }
  }

  @override
  Widget build(BuildContext context) {
    final resultText = getResultText();
    final message = getMessage();

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: Text(
          'BMI Calculator',
          style: TextStyle(color: AppColors.fontColor),
        ),
        backgroundColor: AppColors.greyColor,
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Text(
              'Your Result',
              style: TextStyles.bodyStyle(
                  color: AppColors.fontColor,
                  fontSize: 30,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: AppColors.greyColor,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    resultText,
                    style: TextStyles.bodyStyle(
                        color: Colors.green,
                        fontSize: 22,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    bmi.toStringAsFixed(1),
                    style: TextStyles.bodyStyle(
                        color: AppColors.fontColor,
                        fontSize: 60,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: Text(
                      message,
                      textAlign: TextAlign.center,
                      style: TextStyles.bodyStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 60,
            child: MaterialButton(
              color: AppColors.primaryColor,
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                'Re - Calculate',
                style: TextStyles.bodyStyle(
                    color: AppColors.fontColor, fontSize: 22),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
