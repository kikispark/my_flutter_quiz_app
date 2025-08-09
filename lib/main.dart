import 'package:flutter/material.dart';
import 'package:flutter_complete_guide/question.dart';
import 'answer.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _MyAppState();
    ;
  }
}

class _MyAppState extends State<MyApp> {
  var _questionIndex = 0;
  void _answerQuestion() {
    setState(() {
      _questionIndex = _questionIndex + 1;
    });
    print(_questionIndex);
  }

  @override
  Widget build(BuildContext context) {
    final questions = const [
      {
        'questionText': 'What is your favorite color?',
        'answers': ['red', 'blue', 'green', 'yellow'],
      },
      {
        'questionText': 'What is your favorite animal?',
        'answers': ['cat', 'dog', 'bird'],
      },
      {
        'questionText': 'What is your favorite food?',
        'answers': ['kosksi', 'makrouna', 'pizza', 'riz'],
      },
    ];

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('my first app lesssssgoooo'),
          backgroundColor: Colors.blue,
        ),
        body: Column(
          children: [
            Question(questions[_questionIndex]['questionText'] as String),
            ...(questions[_questionIndex]['answers'] as List<String>)
                .map((answer) => Answer(_answerQuestion, answer))
                .toList(),
          ],
        ),
      ),
    );
  }
}
