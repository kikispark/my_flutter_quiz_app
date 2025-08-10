import 'package:flutter/material.dart';

class Result extends StatelessWidget {
  final int resultScore;
  final VoidCallback resetHandler;

  Result(this.resultScore, this.resetHandler);

  String get resultPhrase {
    var resultText = 'You did it';
    if (resultScore >= 8) {
      resultText = 'You are awesome and innocent';
    } else if (resultScore <= 12) {
      resultText = 'Pretty likeable!';
    } else if (resultScore <= 16) {
      resultText = 'You are ... strange?!';
    } else {
      resultText = 'You are so bad!';
    }
    return resultText;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
            child: Text('try again'),
            onPressed: resetHandler,
          ),

          // TextButton(
          //   style: TextButton.styleFrom(foregroundColor: Colors.blue),
          //   child: Text('Text Button'),
          //   onPressed: () {
          //     print('Pressed text button!');
          //   },
          // ),

          // OutlinedButton(
          //   style: OutlinedButton.styleFrom(
          //     foregroundColor: Colors.blue,
          //     side: BorderSide(color: Colors.orange),
          //   ),
          //   child: Text('Outlined Button'),
          //   onPressed: () {
          //     print('Pressed outlined!');
          //   },
          // ),
          Text(
            resultPhrase,
            style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
