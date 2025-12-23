import 'package:flutter/material.dart';

void main() 
{
  runApp(MyApp1());
}



class MyApp1 extends StatelessWidget {
  const MyApp1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Hello World"),
      ),
    );
  }
}