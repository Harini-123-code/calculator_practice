import 'package:calculator/viewmodel/calculator_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

 Widget _buildButton(BuildContext context,String text,){
 return ElevatedButton(onPressed: () 
 
 {
  context.read<CalculatorProvider>().calculate(text);
 }, 
 style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
 child: Text(text, style: const TextStyle(fontSize: 22,color: Colors.black)));
 }


  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CalculatorProvider>();

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(provider.userinput,
                      style: const TextStyle(fontSize: 28)),
                  const SizedBox(height: 10),
                  Text(provider.result,
                      style: const TextStyle(
                          fontSize: 40, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          Expanded(
            
            
            flex: 2,
            child: GridView.count(
              
              crossAxisCount: 4,
              padding: const EdgeInsets.all(12),
              children: [
              
                _buildButton(context, "c"),
                _buildButton(context, "Del"),
                _buildButton(context, "/"),
                _buildButton(context, "*"),
                _buildButton(context, "7"),
                _buildButton(context, "8"),
                _buildButton(context, "9"),
                _buildButton(context, "-"),
                _buildButton(context, "4"),
                _buildButton(context, "5"),
                _buildButton(context, "6"),
                _buildButton(context, "+"),
                _buildButton(context, "1"),
                _buildButton(context, "2"),
                _buildButton(context, "3"),
                _buildButton(context, "="),
                _buildButton(context, "0"),
                _buildButton(context, "."),
              ],
            ),
          ),
        ],
      )
    );
  }
}