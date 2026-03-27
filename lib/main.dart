import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

void main() => runApp(new MaterialApp(
  title: "BMI Calculator",
  home: BMICalculator(),
));

class BMICalculator extends StatefulWidget {
  const BMICalculator({super.key});

  @override
  State<BMICalculator> createState() => _BMICalculatorState();
}

class _BMICalculatorState extends State<BMICalculator> {
  final heightController = TextEditingController();
  final weightController = TextEditingController();

  var result = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("BMI Calculator"),
      ),
      body: Container(
        height: MediaQuery.of(context).size.height / 2,
        width: MediaQuery.of(context).size.width,
        child: Card(
          child: Column(
            children: <Widget>[
              // HEIGHT INPUT
              ListTile(
                title: TextField(
                  controller: heightController,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    hintText: "Enter Height (meters)",
                  ),
                ),
                trailing: Text(
                  "m",
                  style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                      fontSize: 25),
                ),
              ),

              // WEIGHT INPUT
              ListTile(
                title: TextField(
                  controller: weightController,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    hintText: "Enter Weight (kg)",
                  ),
                ),
                trailing: Text(
                  "kg",
                  style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                      fontSize: 25),
                ),
              ),

              // BUTTON
              IconButton(
                onPressed: () => calculateBMI(context),
                icon: Icon(Icons.calculate),
              ),

              // RESULT
              ListTile(
                title: Chip(
                  label: Text(
                    result,
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void calculateBMI(BuildContext context) {
    var height = double.parse(heightController.text);
    var weight = double.parse(weightController.text);

    var bmi = weight / (height * height);

    String status = "";

    if (bmi < 18.5) {
      status = "Underweight";
    } else if (bmi >= 18.5 && bmi < 25) {
      status = "Normal";
    } else {
      status = "Overweight";
    }

    result = "BMI: ${bmi.toStringAsFixed(2)}\n$status";

    setState(() {});
  }
}