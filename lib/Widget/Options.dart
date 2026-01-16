import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controller/QuizController.dart';
import 'package:take_quize/Constrant/AppTheme/color_style.dart';

class Option extends StatelessWidget {
  const Option({
    super.key,
    required this.text,
    required this.index,
    required this.press,
  });

  final String text;
  final int index;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    final QuizPlayController controller = Get.find();

    return Obx(() {
      // Check if this option is selected
      bool isSelected = controller.isSelectedIndex.value == index.toString();
      bool answered = controller.isSelectedAnswer.isNotEmpty;

      // Determine color
      Color borderColor = Colors.grey;
      Color fillColor = Colors.white;
      IconData? icon;

      if (answered) {
        if (isSelected) {
          if (controller.isSelectedAnswer.value == controller.isAnswerIndex.value) {
            borderColor = Colors.green;
            fillColor = Colors.green.withOpacity(0.2);
            icon = Icons.check;
          } else {
            borderColor = Colors.red;
            fillColor = Colors.red.withOpacity(0.2);
            icon = Icons.close;
          }
        } else if (controller.isAnswerIndex.value == text) {
          // Highlight the correct answer if it’s not selected
          borderColor = Colors.green;
          fillColor = Colors.green.withOpacity(0.2);
          icon = Icons.check;
        }
      } else {
        borderColor = Colors.grey;
        fillColor = Colors.white;
        icon = null;
      }

      return InkWell(
        onTap: answered ? null : press, // Disable after answer
        child: Container(
          margin: const EdgeInsets.only(top: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: fillColor,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: borderColor),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${index + 1}. $text",
                style: const TextStyle(fontSize: 16),
              ),
              if (icon != null)
                Container(
                  height: 26,
                  width: 26,
                  decoration: BoxDecoration(
                    color: icon == Icons.check ? Colors.green : Colors.red,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Icon(icon, size: 16, color: Colors.white),
                ),
            ],
          ),
        ),
      );
    });
  }
}
