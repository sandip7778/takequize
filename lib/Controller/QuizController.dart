import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../Model/QuizModel.dart';
import '../../Screen/score_screen.dart';

class QuizPlayController extends GetxController {
  // ---------------- DATA ----------------
  var quizDataList = <QuizModel>[].obs;

  var categoryId = ''.obs;
  var totalQuestionLimit = ''.obs;

  // ---------------- TIMER ----------------
  var totalTimeStart = 10.obs;
  var secondsRemaining = 10.obs;
  Timer? _timer;

  // ---------------- QUIZ STATE ----------------
  var currentQuestionIndex = 1.obs;

  var isSelectedIndex = ''.obs;
  var isSelectedAnswer = ''.obs;
  var isAnswerIndex = ''.obs;
  var isAnswered = false.obs;

  var totalAnswer = 0.obs;
  var totalWrongAnswer = 0.obs;
  var totalPoints = 0.0.obs;
  var gameTotalPoints = 0.obs;

  final PageController pageController = PageController();

  // ---------------- TIMER LOGIC ----------------
  void startTimer() {
    if (quizDataList.isEmpty) return;

    _timer?.cancel();
    secondsRemaining.value = totalTimeStart.value;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining.value > 0) {
        secondsRemaining.value--;
      } else {
        timer.cancel();
        nextQuestion();
      }
    });
  }

  // ---------------- OPTION SELECT ----------------
  void selected(String index, String selectedAnswer, String correctAnswer) {
    if (isAnswered.value) return;

    isSelectedIndex.value = index;
    isSelectedAnswer.value = selectedAnswer;
    isAnswerIndex.value = correctAnswer;
    isAnswered.value = true;

    if (selectedAnswer == correctAnswer) {
      totalAnswer.value++;

      final perQuestionPoint =
          gameTotalPoints.value / quizDataList.length;

      totalPoints.value += perQuestionPoint;
    } else {
      totalWrongAnswer.value++;
    }
  }

  // ---------------- NEXT QUESTION ----------------
  void nextQuestion() {
    if (currentQuestionIndex.value < quizDataList.length) {
      currentQuestionIndex.value++;

      isSelectedIndex.value = '';
      isSelectedAnswer.value = '';
      isAnswerIndex.value = '';
      isAnswered.value = false;

      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );

      startTimer();
    } else {
      _timer?.cancel();
      Get.off(() => const ScoreScreen());
    }
  }

  // ---------------- LOAD QUESTIONS BY CATEGORY ----------------
  void loadQuestionsByCategory(String catId) {
    quizDataList.clear();

    if (catId == '1') {
      // -------- PROGRAMMING --------
      quizDataList.addAll([
        QuizModel(
          title: "Which language is used in Flutter?",
          answer: "Dart",
          options: [
            Options(option: "Java"),
            Options(option: "Kotlin"),
            Options(option: "Dart"),
            Options(option: "Swift"),
          ],
        ),
        QuizModel(
          title: "Which keyword is constant in Dart?",
          answer: "const",
          options: [
            Options(option: "final"),
            Options(option: "var"),
            Options(option: "const"),
            Options(option: "static"),
          ],
        ),
        QuizModel(
          title: "What is OOP?",
          answer: "Object Oriented Programming",
          options: [
            Options(option: "Open Online Program"),
            Options(option: "Object Oriented Programming"),
            Options(option: "Only Object Program"),
            Options(option: "None"),
          ],
        ),
        QuizModel(
          title: "Which widget is immutable?",
          answer: "StatelessWidget",
          options: [
            Options(option: "StatefulWidget"),
            Options(option: "StatelessWidget"),
            Options(option: "InheritedWidget"),
            Options(option: "Container"),
          ],
        ),
        QuizModel(
          title: "Flutter is developed by?",
          answer: "Google",
          options: [
            Options(option: "Facebook"),
            Options(option: "Microsoft"),
            Options(option: "Google"),
            Options(option: "Apple"),
          ],
        ),
      ]);
    }

    else if (catId == '2') {
      // -------- GENERAL KNOWLEDGE --------
      quizDataList.addAll([
        QuizModel(
          title: "Capital of India?",
          answer: "New Delhi",
          options: [
            Options(option: "Mumbai"),
            Options(option: "Delhi"),
            Options(option: "New Delhi"),
            Options(option: "Chennai"),
          ],
        ),
        QuizModel(
          title: "Largest ocean?",
          answer: "Pacific Ocean",
          options: [
            Options(option: "Indian Ocean"),
            Options(option: "Atlantic Ocean"),
            Options(option: "Pacific Ocean"),
            Options(option: "Arctic Ocean"),
          ],
        ),
        QuizModel(
          title: "National bird of India?",
          answer: "Peacock",
          options: [
            Options(option: "Parrot"),
            Options(option: "Peacock"),
            Options(option: "Eagle"),
            Options(option: "Sparrow"),
          ],
        ),
        QuizModel(
          title: "Who invented computer?",
          answer: "Charles Babbage",
          options: [
            Options(option: "Alan Turing"),
            Options(option: "Charles Babbage"),
            Options(option: "Einstein"),
            Options(option: "Newton"),
          ],
        ),
        QuizModel(
          title: "Largest planet?",
          answer: "Jupiter",
          options: [
            Options(option: "Earth"),
            Options(option: "Mars"),
            Options(option: "Jupiter"),
            Options(option: "Saturn"),
          ],
        ),
      ]);
    }

    else if (catId == '3') {
      // -------- SCIENCE --------
      quizDataList.addAll([
        QuizModel(
          title: "Chemical symbol of Water?",
          answer: "H2O",
          options: [
            Options(option: "CO2"),
            Options(option: "H2O"),
            Options(option: "O2"),
            Options(option: "NaCl"),
          ],
        ),
        QuizModel(
          title: "Speed of light?",
          answer: "3×10^8 m/s",
          options: [
            Options(option: "3×10^6 m/s"),
            Options(option: "3×10^8 m/s"),
            Options(option: "3×10^5 m/s"),
            Options(option: "None"),
          ],
        ),
        QuizModel(
          title: "Human blood color?",
          answer: "Red",
          options: [
            Options(option: "Blue"),
            Options(option: "Green"),
            Options(option: "Red"),
            Options(option: "Yellow"),
          ],
        ),
        QuizModel(
          title: "Gas used in respiration?",
          answer: "Oxygen",
          options: [
            Options(option: "Nitrogen"),
            Options(option: "Oxygen"),
            Options(option: "Carbon"),
            Options(option: "Hydrogen"),
          ],
        ),
        QuizModel(
          title: "Earth revolves around?",
          answer: "Sun",
          options: [
            Options(option: "Moon"),
            Options(option: "Mars"),
            Options(option: "Sun"),
            Options(option: "Jupiter"),
          ],
        ),
      ]);
    }

    startTimer();
  }

  // ---------------- INIT ----------------
  @override
  void onInit() {
    super.onInit();

    ever<String>(categoryId, (cat) {
      if (cat.isNotEmpty) {
        loadQuestionsByCategory(cat);
      }
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    pageController.dispose();
    super.onClose();
  }
}
