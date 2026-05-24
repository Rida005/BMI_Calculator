import 'package:bmi_calculator/homeScreen/WidgetGenderCard.dart';
import 'package:bmi_calculator/rsulltPage/result_page.dart';
import 'package:bmi_calculator/homeScreen/textFormFiel.dart' show textField;
import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  bool isFemaleGender = false;
  bool isMaleGender = false;

  int age = 0;

  double result = 0;
  double height = 0;
  double weight = 0;

  final TextEditingController _heightControlller =
      TextEditingController();
  final TextEditingController _weightController =
      TextEditingController();

  String getBMI() {
    if (result <= 18.5) return "Underweight";
    if (result <= 24.9) return "Normal weight";
    if (result <= 29.9) return "Overweight";
    return "Obesity";
  }

  void calculateBMI() {
    try {
      if (_heightControlller.text.isNotEmpty &&
          _weightController.text.isNotEmpty) {
        height =
            double.parse(_heightControlller.text) / 100;

        weight =
            double.parse(_weightController.text);

        if (!isMaleGender && !isFemaleGender) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content:
                    Text("Please select gender")),
          );
          return;
        }

        if (age <= 0) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content: Text(
                    "Please enter valid age")),
          );
          return;
        }

        if (height <= 0 || weight <= 0) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content: Text(
                    "Height & Weight must be > 0")),
          );
          return;
        }

        result =
            weight / (height * height);

        String category = getBMI();

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                ResultPage(
                    result: result,
                    category: category),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content:
                  Text("All fields required")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content:
                Text("Enter valid numbers")),
      );
    }
  }

  void _ageIncrement() {
    setState(() {
      age++;
    });
  }

  void _ageDecrement() {
    setState(() {
      if (age > 0) age--;
    });
  }

  @override
  Widget build(BuildContext context) {
    var screen =
        MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black38,

      appBar: AppBar(
        title: const Text(
          "BMI Calculator",
          style: TextStyle(
              fontSize: 26,
              color: Colors.white),
        ),
        centerTitle: true,
      ),

      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.grey,
              Colors.black87
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SingleChildScrollView(
          child: Padding(
            padding:
                const EdgeInsets.all(20),

            child: Column(
              children: [

                /// Gender Section
                const Text(
                  "Select Gender",
                  style: TextStyle(
                      fontSize: 20,
                      color: Colors.white),
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment
                          .spaceEvenly,
                  children: [

                    genderCard(
                        icon: Icons.male,
                        label: "Male",
                        selected:
                            isMaleGender,
                        color: Colors.blue,
                        onTap: () {
                          setState(() {
                            isMaleGender =
                                true;
                            isFemaleGender =
                                false;
                          });
                        }),

                    genderCard(
                        icon: Icons.female,
                        label: "Female",
                        selected:
                            isFemaleGender,
                        color:
                            Colors.pinkAccent,
                        onTap: () {
                          setState(() {
                            isFemaleGender =
                                true;
                            isMaleGender =
                                false;
                          });
                        }),
                  ],
                ),

                const SizedBox(height: 30),

                /// Age Section
                const Text(
                  "Age",
                  style: TextStyle(
                      fontSize: 20,
                      color: Colors.white),
                ),

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: [

                    Text(
                      age.toString(),
                      style:
                          const TextStyle(
                        fontSize: 40,
                        color:
                            Colors.white,
                      ),
                    ),

                    Column(
                      children: [
                        IconButton(
                          onPressed:
                              _ageIncrement,
                          icon: const Icon(
                              Icons
                                  .arrow_drop_up),
                          color:
                              Colors.white,
                        ),

                        IconButton(
                          onPressed:
                              _ageDecrement,
                          icon: const Icon(
                              Icons
                                  .arrow_drop_down),
                          color:
                              Colors.white,
                        ),
                      ],
                    )
                  ],
                ),

                const SizedBox(height: 30),

                /// Height Field
                textField(
                    controller:
                        _heightControlller,
                    label: "Height (cm)",
                    icon:
                        Icons.height),

                const SizedBox(height: 20),

                /// Weight Field
                textField(
                    controller:
                        _weightController,
                    label: "Weight (kg)",
                    icon: Icons
                        .line_weight),

                const SizedBox(height: 40),

                SizedBox(
                  width:
                      screen.width * 0.6,
                  height: 50,

                  child:
                      ElevatedButton(
                    onPressed:
                        calculateBMI,
                    child: const Text(
                      "Calculate BMI",
                      style:
                          TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

 

}