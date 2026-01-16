import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:take_quize/Constrant/AppTheme/color_style.dart';
import 'package:take_quize/Screen/HomeScreen.dart';

import '../Controller/QuizController.dart';
import '../Controller/point_controller.dart';

class ScoreScreen extends StatelessWidget {
  const ScoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final QuizPlayController quizController = Get.find<QuizPlayController>();
    final PointsController pointsController = Get.find<PointsController>();

    // Add points only once when screen opens
    Future.microtask(() {
      pointsController.addPoints(quizController.totalPoints.value);
    });

    return Scaffold(
      backgroundColor: primary_color,
      appBar: AppBar(
        backgroundColor: primary_color,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Quiz Result",
          style: TextStyle(color: Colors.white),
        ),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Obx(() {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.emoji_events,
                    size: 80,
                    color: Colors.orange,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "${quizController.totalPoints.value.toStringAsFixed(1)} Points",
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),
                  _resultRow(
                    "Total Questions",
                    quizController.quizDataList.length.toString(),
                  ),
                  _resultRow(
                    "Correct Answers",
                    quizController.totalAnswer.value.toString(),
                  ),
                  _resultRow(
                    "Wrong Answers",
                    quizController.totalWrongAnswer.value.toString(),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        // Go back home and clear quiz screens
                        Get.offAll(() => const HomeScreen());
                      },
                      child: const Text(
                        "Back to Home",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }

  Widget _resultRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 16)),
          Text(value,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
