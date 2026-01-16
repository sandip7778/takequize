import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:take_quize/Constrant/AppTheme/color_style.dart';

import '../Controller/QuizController.dart';
import '../Widget/Options.dart';

class QuizPlayScreen extends StatelessWidget {
  const QuizPlayScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final QuizPlayController controller = Get.put(QuizPlayController());
    final args = Get.arguments ?? {};

    controller.categoryId.value = args['category_id'] ?? '';
    controller.totalTimeStart.value = int.parse(args['totalTime'] ?? '10');
    // controller.totalTime.value = controller.totalTimeStart.value;
    controller.secondsRemaining.value = controller.totalTimeStart.value;
    controller.gameTotalPoints.value =
        int.parse(args['totalPoints'] ?? '100');
    controller.totalQuestionLimit.value = args['questionLimit'] ?? '5';

    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        title: Obx(() {
        final totalQuestions = controller.quizDataList.length;
        final currentIndex = controller.currentQuestionIndex;
        return Text(
          'Question ${totalQuestions == 0 ? 0 : currentIndex}/${totalQuestions}',
          style: const TextStyle(color: Colors.white),
        );

      }),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Obx(() => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.timer, color: Colors.white),
                const SizedBox(width: 4),
                Text(
                  '${controller.secondsRemaining.value}s',
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            )),
          ),
          SizedBox(width: 8,)
        ],
        backgroundColor: primary_color,
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.quizDataList.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          }
          return PageView.builder(
            controller: controller.pageController,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.quizDataList.length,
            itemBuilder: (context, index) {
              final question = controller.quizDataList[index];
              return Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Card(
                      color: Colors.white,
                      child: Container(
                        width: double.infinity,
                        height: 150,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Center(
                            child: Text(
                              question.title ?? '',
                              style: const TextStyle(fontSize: 18),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...(question.options ?? [])
                        .asMap()
                        .entries
                        .map((entry) {
                      final i = entry.key;
                      final option = entry.value;

                      return Option(
                        index: i,
                        text: option.option ?? '',
                        press: () => controller.selected(
                          i.toString(),
                          option.option ?? '',
                          question.answer ?? '',
                        ),
                      );
                    }).toList(),
                  ],
                ),
              );
            },
          );
        }),
      ),
      bottomNavigationBar: Container(
          height: 80,
          color: Colors.white,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Card(
                    color: primary_assent,
                    child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Icon(Icons.emoji_events, color: Colors.orange),
                            SizedBox(width: 4),
                            Obx((){
                              return Text(
                                ' Points : ${controller.totalPoints.toStringAsFixed(2)}',
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500,color: Colors.white),
                              );
                            })
                          ],
                        )
                    ),
                  ),
                  SizedBox(
                    width: 150,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        controller.nextQuestion();
                      },
                      child: const Text('Next'),
                    ),
                  ),
                ],
              ),
            ),
          )
      ),

    );
  }
}
