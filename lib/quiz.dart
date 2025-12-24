import 'package:flutter/material.dart';
import 'dart:async';
import 'package:hng1_quiz_app_new/db/quiz_data.dart';
import 'package:hng1_quiz_app_new/quiz_result.dart';
import 'package:hng1_quiz_app_new/themes.dart'; 

class QuizScreen extends StatefulWidget {
  final List<Question> quizQuestions;
  const QuizScreen({super.key, required this.quizQuestions});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late List<Question> currentQuestions;
  List<Map<String, dynamic>> wrongAnswers = [];
  int currentIndex = 0;
  int? selectedIndex;
  int score = 0;

  int remainingSeconds = 60;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    currentQuestions = widget.quizQuestions;
    startTimer();
  }

  void startTimer() {
    timer?.cancel();
    remainingSeconds = 60;

    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      if (remainingSeconds > 0) {
        setState(() {
          remainingSeconds--;
        });
      } else {
        timer.cancel();
        moveToNextQuestion();
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  String formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remaining = seconds % 60;
    String minutesStr = minutes.toString().padLeft(2, '0');
    String secondsStr = remaining.toString().padLeft(2, '0');
    return "$minutesStr:$secondsStr";
  }

  void moveToNextQuestion() {
    timer?.cancel();
    final currentQuestion = currentQuestions[currentIndex];

    if (selectedIndex != null &&
        currentQuestion.options[selectedIndex!] == currentQuestion.answer) {
      score++;
    } else {
      wrongAnswers.add({
        'question': currentQuestion.question,
        'selected': selectedIndex != null
            ? currentQuestion.options[selectedIndex!]
            : 'No answer selected',
        'correct': currentQuestion.answer,
      });
    }

    if (currentIndex < currentQuestions.length - 1) {
      setState(() {
        currentIndex++;
        selectedIndex = null;
      });
      startTimer();
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(
            score: score,
            totalQuestions: currentQuestions.length,
            wrongAnswers: wrongAnswers,
          ),
        ),
      );
    }
  }

  void moveToPreviousQuestion() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
        selectedIndex = null;
      });
      startTimer();
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = currentQuestions[currentIndex];
    final primaryColor = AppTheme.purple;
    final accentColor = AppTheme.orange;

    return SafeArea(
      child: Scaffold(
        backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
        appBar: AppBar(
         
          
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //Timer for one minute
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(Icons.timer, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(width: 6),
                  Text(
                    formatTime(remainingSeconds),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.orange,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              //Question Container
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.pink.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  question.question,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.darkBlue,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // Answer Options Container 
              Expanded(
                child: ListView.builder(
                  itemCount: question.options.length,
                  itemBuilder: (context, index) {
                    final isSelected = selectedIndex == index;
                    return GestureDetector(
                      onTap: () => setState(() => selectedIndex = index),
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isSelected ? accentColor : primaryColor,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 5,
                              offset: const Offset(2, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                question.options[index],
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                            ),
                            if (isSelected)
                              const Icon(Icons.check_circle,
                                  color: Colors.white),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 15),

              //  Navigation Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton.icon(
                    onPressed: moveToPreviousQuestion,
                    icon: const Icon(Icons.arrow_back_ios, size: 18),
                    label: const Text("Back"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.darkBlue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: moveToNextQuestion,
                    icon: const Icon(Icons.arrow_forward_ios, size: 18),
                    label: const Text("Next"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.orange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
