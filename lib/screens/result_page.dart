import 'package:bmi/components/button_key.dart';
import 'package:bmi/components/reusablecard.dart';
import 'package:bmi/constant.dart';
import 'package:bmi/data.dart';
import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Extract the arguments passed from the previous screen
    final args = ModalRoute.of(context)!.settings.arguments as ResultArguments;

    return Scaffold(
      appBar: AppBar(title: const Text('BMI CALCULATOR')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Center(child: Text('Your Result', style: ktitleTextStyle)),
          ),
          Expanded(
            flex: 5,
            child: Reusablecard(
              color: kactiveCardColor,
              cardchild: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(args.bmiResult.toUpperCase(), style: kresultTextStyle),
                  Text(args.resultText, style: kBMITextStyle),
                  Text(
                    args.interpretationText,
                    style: kbodyTextStyle,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
          ButtonKey(
            onPressed: () {
              Navigator.pop(context);
            },
            text: 'RE-CALCULATE',
          ),
        ],
      ),
    );
  }
}
