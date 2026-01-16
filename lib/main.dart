import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:take_quize/Controller/auth_controller.dart';
import 'package:take_quize/Screen/HomeScreen.dart';
import 'package:take_quize/Screen/splash_screen.dart';

import 'Controller/point_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize PointsController globally
  Get.put(AuthController(), permanent: true);
  Get.put(PointsController(), permanent: true);

  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Take Quiz',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: SplashScreen(),
    );
  }
}

