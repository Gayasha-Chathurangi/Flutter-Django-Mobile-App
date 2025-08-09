import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// Define a model for the data you get from API
class Calculation {
  final String inputText;
  final double result;

  Calculation({required this.inputText, required this.result});

  factory Calculation.fromJson(Map<String, dynamic> json) {
    return Calculation(
      inputText: json['input_text'],
      result: json['result'].toDouble(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  late Future<List<Calculation>> calculations;

  @override
  void initState() {
    super.initState();
    calculations = fetchCalculations();
  }

  Future<List<Calculation>> fetchCalculations() async {
    final url = 'http://127.0.0.1:8000/calculator/api/'; // <-- Put your endpoint here
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => Calculation.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load calculations');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Calculator Results')),
      body: FutureBuilder<List<Calculation>>(
        future: calculations,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            final list = snapshot.data!;
            return ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, index) {
                final calc = list[index];
                return ListTile(
                  title: Text(calc.inputText),
                  subtitle: Text('Result: ${calc.result}'),
                );
              },
            );
          } else {
            return Center(child: Text('No Data'));
          }
        },
      ),
    );
  }
}
