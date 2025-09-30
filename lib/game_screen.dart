import 'package:flutter/material.dart';
import 'finish_screen.dart';
import 'level_data.dart';
import 'main.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  _GamePageState createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  int currentLevel = 0;
  String userAnswer = "";

  void showTopSnackBar(BuildContext context, String message, bool success) {
    final overlay = Overlay.of(context);
    final entry = OverlayEntry(
      builder: (context) => Positioned(
        top: 150,
        left: 20,
        right: 20,
        child: Material(
          elevation: 10,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: success ? Colors.green : Colors.red,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(
                  success ? Icons.check_circle : Icons.error,
                  color: Colors.white,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    message,
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    overlay.insert(entry);
    Future.delayed(const Duration(seconds: 2), () => entry.remove());
  }

  void checkAnswer(String letter) {
    setState(() {
      userAnswer += letter;
      if (userAnswer.length == levels[currentLevel].answer.length) {
        if (userAnswer == levels[currentLevel].answer) {
          showTopSnackBar(context, "✅ Correct!", true);
          Future.delayed(const Duration(seconds: 1), () {
            setState(() {
              currentLevel++;
              userAnswer = "";
              coins += 100;
            });
          });
        } else {
          showTopSnackBar(context, "❌ Try again!", false);
          userAnswer = "";
        }
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    if (currentLevel >= levels.length) {
      Future.microtask(() {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => FinalPage(),
          ),
        );
      });
      return SizedBox.shrink();
    }

    final level = levels[currentLevel];

    return Scaffold(
      backgroundColor: Colors.blueAccent,
      appBar: AppBar(
        backgroundColor: Color(0xFF58B2EE),
        title: Text("Level ${level.id}"),
        actions: [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Row(
              children: [
                Icon(Icons.monetization_on, color: Colors.yellow),
                Text("$coins", style: TextStyle(fontSize: 18)),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                width: 180,
                height: 250,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      spreadRadius: 4,
                      blurRadius: 1,
                      offset: Offset(5, 15),
                    ),
                  ],
                ),
                child: Image.asset(level.image1),
              ),
              Container(
                width: 180,
                height: 250,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      spreadRadius: 4,
                      blurRadius: 1,
                      offset: Offset(5, 15),
                    ),
                  ],
                ),
                child: Image.asset(level.image2),
              ),
            ],
          ),
          SizedBox(height: 50),
          Container(
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
                color: Color(0xFF58B2EE),
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.5),
                    spreadRadius: 2,
                    blurRadius: 1,
                    offset: Offset(5, 15),
                  ),
                ]
            ),
            child: Text(
              level.hint,
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          SizedBox(height: 30),
          Wrap(
            children: List.generate(level.answer.length, (index) {
              return Container(
                width: 60,
                height: 60,
                margin: EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    userAnswer.length > index ? userAnswer[index] : "",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
              );
            }),
          ),
          SizedBox(height: 20),
          Wrap(
            spacing: 8,
            children: level.letters.map((letter) {
              return ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.primaries[currentLevel % Colors.primaries.length],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 5,
                  minimumSize: Size(50, 50),
                  padding: EdgeInsets.all(10)
                ),
                onPressed: () => checkAnswer(letter),
                child: Text(letter,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
