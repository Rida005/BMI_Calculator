import 'package:flutter/material.dart';
class ResultPage extends StatelessWidget{
    final double result;
  final String category;
const ResultPage({super.key, required this.result, required this.category});


  @override
  Widget build(BuildContext context) {
    return   Scaffold(
          
           
      appBar: AppBar(
         flexibleSpace: Container(
    decoration: BoxDecoration(
      gradient: RadialGradient(
        colors: [Colors.grey, Colors.grey], // Gradient colors
      
      ),
    ),
  ),
        title: Text("BMI Result"),
      ),
      body: 
      Center(
        child: Container(
          width: double.infinity,
          height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.grey,Colors.black87],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ) ,
        child :Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Your BMI is: ${result.toStringAsFixed(2)}",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold,color: Colors.white
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Category: $category",
                style: TextStyle(fontSize: 20, color: Colors.white,fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // Navigate back to the previous screen
                },
                child: Text("Go Back"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}