import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  return runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.red,
        appBar: AppBar(
          title: Text(
            'Dicee',
            style: TextStyle(
              fontSize: 50.0,
              color: Colors.white,
            ),
          ),
          backgroundColor: Colors.red
        ),
        body: DicePage(),
      ),
    ),
  );
}

class DicePage extends StatefulWidget {

  const DicePage({super.key});

  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {

  late int leftDiceNumber = randomInt();
  late int rightDiceNumber = randomInt();

  int randomInt() => Random().nextInt(6) + 1;
  void rollBothDie() {
    setState(() {
      leftDiceNumber = randomInt();
      rightDiceNumber = randomInt();      
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Sum = ${leftDiceNumber + rightDiceNumber}',
          style: TextStyle(
            color: Colors.white,
            fontSize: 50.0,
          ),
        ),
        SizedBox(height: 10.0),
        Center(
          child: Row(
            children: <Widget>[
              Expanded(
                child: TextButton(
                  onPressed: rollBothDie,
                  child: Image.asset('images/dice$leftDiceNumber.png'),
                )
              ),
              Expanded(
                child: TextButton(
                  onPressed: rollBothDie,
                  child: Image.asset('images/dice$rightDiceNumber.png'),
                )
              ),
            ],
          ),
        ),
      ],
    );
  }
}
