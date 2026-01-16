import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:take_quize/Constrant/AppTheme/veriable.dart';
import 'package:take_quize/Controller/auth_controller.dart';
import 'package:take_quize/Screen/quiz_play_screen.dart';

import '../Constrant/AppTheme/color_style.dart';
import '../Controller/QuizController.dart';
import '../Controller/point_controller.dart';
import '../Widget/RoundedBox.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pointsController = Get.find<PointsController>();
    final authController = Get.find<AuthController>();
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 270,
              decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage('assets/images/back_h.png'),
                    fit: BoxFit.cover
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),

              ),
              child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                 Obx((){
                                   return   Text("Hi, ${authController.name.value}",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: Colors.white),);
                                 }),
                                  Text("Well-Come to Take Quize",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.white),)
                                ],
                              ),
                            ),
                            InkWell(
                              onTap: (){
                                authController.logout();
                              },
                              child: Container(
                                width: 42,
                                height: 42,
                                child: Icon(Icons.logout),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    color: Colors.white
                                ),
                              ),
                            )
                          ],
                        ),
                        SizedBox(height: 20,),
                        Card(
                          color: Colors.white,
                          elevation: 0.4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30), // <- set border radius here
                          ),
                          child: Container(
                            width: 120,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.offline_bolt_outlined,color: primary_color,size: 32,),
                                  SizedBox(width: 5,),
                                 Obx((){
                                   return  Text('${pointsController.totalPoints.value}',style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),);
                                 })
                                ],
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0),
                          child: Text('Your Points',style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.bold),),
                        )
                      ],
                    ),
                  )
              ),
            ),
            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Game Level",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.black),),
                  SizedBox(height: 10,),
                  InkWell(
                    onTap: (){
                      Get.to(
                            () => const QuizPlayScreen(),
                        binding: BindingsBuilder(() {
                          Get.put(QuizPlayController());
                        }),
                        arguments: {
                          'category_id': '1',
                          'totalTime': '10',
                          'totalPoints': '100',
                          'questionLimit': '5',
                        },
                      );
                    },
                    child: Card(
                      elevation: 1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Container(
                        width: double.infinity,
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          image: DecorationImage(
                            image: NetworkImage(
                              "${Veriables.backG1}",
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text("Level 1",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: Colors.white),),
                                    Text("play now",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.white),)
                                  ],
                                ),
                              ),
                              Container(
                                width: 42,
                                height: 42,
                                child: Icon(Icons.offline_bolt_rounded,color: primary_color,),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    color: Colors.white
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),
                  InkWell(
                    onTap: (){
                      Get.to(
                            () => const QuizPlayScreen(),
                        binding: BindingsBuilder(() {
                          Get.put(QuizPlayController());
                        }),
                        arguments: {
                          'category_id': '2',
                          'totalTime': '15',
                          'totalPoints': '100',
                          'questionLimit': '5',
                        },
                      );
                    },
                    child: Card(
                      elevation: 1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Container(
                        width: double.infinity,
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          image: DecorationImage(
                            image: NetworkImage(
                              "${Veriables.backG2}",
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text("Level 2",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: Colors.white),),
                                    Text("play now",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.white),)
                                  ],
                                ),
                              ),
                              Container(
                                width: 42,
                                height: 42,
                                child: Icon(Icons.offline_bolt_rounded,color: primary_color,),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    color: Colors.white
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),
                  InkWell(
                    onTap: (){
                      Get.to(
                            () => const QuizPlayScreen(),
                        binding: BindingsBuilder(() {
                          Get.put(QuizPlayController());
                        }),
                        arguments: {
                          'category_id': '3',
                          'totalTime': '10',
                          'totalPoints': '100',
                          'questionLimit': '5',
                        },
                      );

                    },
                    child: Card(
                      elevation: 1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Container(
                        width: double.infinity,
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          image: DecorationImage(
                            image: NetworkImage(
                              "${Veriables.backG1}",
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text("Level 3",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: Colors.white),),
                                    Text("play now",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.white),)
                                  ],
                                ),
                              ),
                              Container(
                                width: 42,
                                height: 42,
                                child: Icon(Icons.offline_bolt_rounded,color: primary_color,),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    color: Colors.white
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
