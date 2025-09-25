import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class CalculatorProvider  extends ChangeNotifier{
  String userinput='';
  String result="0";

  void calculate (String value)
  {
    if(value=='c')
    {
      userinput='';
      result="0";
    }
    else if(value=='Del')
    {
     if(userinput.isNotEmpty){
      userinput=userinput.substring(0,userinput.length-1);
     }
    }
    else if(value=="=")
    {
      calculatorresult();

    }
    else{
      userinput=userinput+value;
    }
        notifyListeners();
    
  }

  void calculatorresult()
  {
    try{
       String exp = userinput.replaceAll("x", "*").replaceAll("÷", "/");
      Parser p = Parser();
      Expression expr = p.parse(exp);
      ContextModel cm = ContextModel();
      double eval = expr.evaluate(EvaluationType.REAL, cm);
      result = eval.toString();
    }
    catch(e)
    {
      result='error';
    }
  }


}