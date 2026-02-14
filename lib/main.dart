import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BMI Calculator',
      theme: ThemeData(primarySwatch: Colors.purple, fontFamily: 'Roboto'),
      home: BMICalculator(),
    );
  }
}

class BMICalculator extends StatefulWidget {
  @override
  State<BMICalculator> createState() => _BMICalculatorState();
}

class _BMICalculatorState extends State<BMICalculator> {
  var weightController = TextEditingController();
  var heightControllerFeet = TextEditingController();
  var heightControllerInches = TextEditingController();

  double? bmiResult;
  String bmiCategory = "";
  String bmiAdvice = "";
  Color bgColor = const Color(0xFF6C63FF);
  bool showResult = false;

  // BMI Categories with colors
  Color getColorForBMI(double bmi) {
    if (bmi < 18.5) {
      return const Color(0xFF3498DB); // Blue - Underweight
    } else if (bmi < 25) {
      return const Color(0xFF27AE60); // Green - Normal
    } else if (bmi < 30) {
      return const Color(0xFFF39C12); // Orange - Overweight
    } else {
      return const Color(0xFFE74C3C); // Red - Obese
    }
  }

  String getCategoryForBMI(double bmi) {
    if (bmi < 18.5) {
      return "Underweight";
    } else if (bmi < 25) {
      return "Normal Weight";
    } else if (bmi < 30) {
      return "Overweight";
    } else {
      return "Obese";
    }
  }

  String getAdviceForBMI(double bmi) {
    if (bmi < 18.5) {
      return "You should eat more nutritious food to gain healthy weight.";
    } else if (bmi < 25) {
      return "Great! You have a healthy weight. Keep maintaining it!";
    } else if (bmi < 30) {
      return "Consider a balanced diet and regular exercise to lose some weight.";
    } else {
      return "It's recommended to consult a healthcare professional for guidance.";
    }
  }

  IconData getIconForBMI(double bmi) {
    if (bmi < 18.5) {
      return Icons.trending_down;
    } else if (bmi < 25) {
      return Icons.favorite;
    } else if (bmi < 30) {
      return Icons.warning_amber;
    } else {
      return Icons.error_outline;
    }
  }

  void calculateBMI() {
    String weightStr = weightController.text.trim();
    String feetStr = heightControllerFeet.text.trim();
    String inchesStr = heightControllerInches.text.trim();

    if (weightStr.isEmpty || feetStr.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please fill in weight and height (feet)'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    double weight = double.tryParse(weightStr) ?? 0;
    double feet = double.tryParse(feetStr) ?? 0;
    double inches = double.tryParse(inchesStr.isEmpty ? "0" : inchesStr) ?? 0;

    if (weight <= 0 || feet <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please enter valid values'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Convert height to meters: 1 foot = 0.3048m, 1 inch = 0.0254m
    double heightInMeters = (feet * 0.3048) + (inches * 0.0254);

    // BMI = weight(kg) / height(m)²
    double bmi = weight / pow(heightInMeters, 2);

    setState(() {
      bmiResult = bmi;
      bmiCategory = getCategoryForBMI(bmi);
      bmiAdvice = getAdviceForBMI(bmi);
      bgColor = getColorForBMI(bmi);
      showResult = true;
    });
  }

  void resetCalculator() {
    setState(() {
      weightController.clear();
      heightControllerFeet.clear();
      heightControllerInches.clear();
      bmiResult = null;
      bmiCategory = "";
      bmiAdvice = "";
      bgColor = const Color(0xFF6C63FF);
      showResult = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedContainer(
        duration: Duration(milliseconds: 500),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [bgColor, bgColor.withOpacity(0.7)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  // Header
                  SizedBox(height: 20),
                  Icon(
                    Icons.monitor_weight_outlined,
                    size: 60,
                    color: Colors.white,
                  ),
                  SizedBox(height: 10),
                  Text(
                    "BMI Calculator",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    "Calculate your Body Mass Index",
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                  ),
                  SizedBox(height: 30),

                  // Input Card
                  Card(
                    elevation: 10,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(25.0),
                      child: Column(
                        children: [
                          // Weight Input
                          TextField(
                            controller: weightController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: "Weight",
                              hintText: "Enter weight in kg",
                              prefixIcon: Icon(
                                Icons.fitness_center,
                                color: bgColor,
                              ),
                              suffixText: "kg",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(
                                  color: bgColor,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 20),

                          // Height Row (Feet & Inches)
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: heightControllerFeet,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    labelText: "Height (Feet)",
                                    hintText: "Feet",
                                    prefixIcon: Icon(
                                      Icons.height,
                                      color: bgColor,
                                    ),
                                    suffixText: "ft",
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                      borderSide: BorderSide(
                                        color: bgColor,
                                        width: 2,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 15),
                              Expanded(
                                child: TextField(
                                  controller: heightControllerInches,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    labelText: "Inches",
                                    hintText: "Inches",
                                    prefixIcon: Icon(
                                      Icons.straighten,
                                      color: bgColor,
                                    ),
                                    suffixText: "in",
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                      borderSide: BorderSide(
                                        color: bgColor,
                                        width: 2,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 25),

                          // Buttons Row
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: calculateBMI,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: bgColor,
                                    foregroundColor: Colors.white,
                                    padding: EdgeInsets.symmetric(vertical: 15),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    elevation: 5,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.calculate),
                                      SizedBox(width: 8),
                                      Text(
                                        "Calculate",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              IconButton(
                                onPressed: resetCalculator,
                                icon: Icon(Icons.refresh, color: bgColor),
                                tooltip: "Reset",
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 25),

                  // Result Card
                  if (showResult && bmiResult != null)
                    AnimatedOpacity(
                      opacity: showResult ? 1.0 : 0.0,
                      duration: Duration(milliseconds: 500),
                      child: Card(
                        elevation: 10,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(25.0),
                          child: Column(
                            children: [
                              Text(
                                "Your Result",
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey[600],
                                ),
                              ),
                              SizedBox(height: 15),

                              // BMI Value Circle
                              Container(
                                width: 150,
                                height: 150,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: bgColor.withOpacity(0.1),
                                  border: Border.all(color: bgColor, width: 4),
                                ),
                                child: Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        bmiResult!.toStringAsFixed(1),
                                        style: TextStyle(
                                          fontSize: 40,
                                          fontWeight: FontWeight.bold,
                                          color: bgColor,
                                        ),
                                      ),
                                      Text(
                                        "BMI",
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(height: 20),

                              // Category with Icon
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    getIconForBMI(bmiResult!),
                                    color: bgColor,
                                    size: 30,
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    bmiCategory,
                                    style: TextStyle(
                                      fontSize: 26,
                                      fontWeight: FontWeight.bold,
                                      color: bgColor,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 15),

                              // Advice
                              Container(
                                padding: EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                  color: bgColor.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Text(
                                  bmiAdvice,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey[700],
                                  ),
                                ),
                              ),
                              SizedBox(height: 20),

                              // BMI Scale
                              _buildBMIScale(),
                            ],
                          ),
                        ),
                      ),
                    ),

                  // BMI Info Card (always visible)
                  if (!showResult)
                    Card(
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          children: [
                            Text(
                              "BMI Categories",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 15),
                            _buildCategoryRow(
                              "Underweight",
                              "< 18.5",
                              Color(0xFF3498DB),
                            ),
                            _buildCategoryRow(
                              "Normal",
                              "18.5 - 24.9",
                              Color(0xFF27AE60),
                            ),
                            _buildCategoryRow(
                              "Overweight",
                              "25 - 29.9",
                              Color(0xFFF39C12),
                            ),
                            _buildCategoryRow(
                              "Obese",
                              "≥ 30",
                              Color(0xFFE74C3C),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryRow(String category, String range, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(5),
            ),
          ),
          SizedBox(width: 15),
          Expanded(child: Text(category, style: TextStyle(fontSize: 16))),
          Text(
            range,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBMIScale() {
    return Column(
      children: [
        Text(
          "BMI Scale",
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
        SizedBox(height: 10),
        Container(
          height: 20,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: LinearGradient(
              colors: [
                Color(0xFF3498DB),
                Color(0xFF27AE60),
                Color(0xFFF39C12),
                Color(0xFFE74C3C),
              ],
            ),
          ),
        ),
        SizedBox(height: 5),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("15", style: TextStyle(fontSize: 12, color: Colors.grey)),
            Text("18.5", style: TextStyle(fontSize: 12, color: Colors.grey)),
            Text("25", style: TextStyle(fontSize: 12, color: Colors.grey)),
            Text("30", style: TextStyle(fontSize: 12, color: Colors.grey)),
            Text("40", style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ],
    );
  }
}
