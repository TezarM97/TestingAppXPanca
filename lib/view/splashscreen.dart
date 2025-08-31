// import 'dart:async';

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:testingappxpanca/controller/controller.dart';
import 'package:testingappxpanca/view/backgroundview/backgroundmodel.dart';
import 'package:testingappxpanca/view/backgroundview/backgroundmodel2.dart';
import 'package:testingappxpanca/view/halamanutama.dart';
import 'package:testingappxpanca/view/style/textstyle.dart';


class SplashscreenPage extends StatefulWidget {
  const SplashscreenPage({super.key});

  @override
  State<SplashscreenPage> createState() => _SplashscreenPageState();
}

class _SplashscreenPageState extends State<SplashscreenPage> {

  void moveOnBoarding(){
      Timer(const Duration(seconds: 3), () => Get.off(const HalamanUtamaPage()));
  }

  late ControllerDashboard controllerDashboard;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    moveOnBoarding();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ControllerDashboard>(builder: (ctx, dashboardController, child){
      return Scaffold(
      body: Stack(
        children: [
          CurvedShape(),
          MotifBackground(),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                  width: 300,
                  child: Lottie.asset(
                    'assets/lottie/splashscreen.json',
                    frameRate: FrameRate.max,
                    // fit: BoxFit.cover,
                  ),
                ),
              Container(
                width: MediaQuery.of(context).size.width,
                margin: EdgeInsets.only(top: 2.0),
                alignment: Alignment.center,
                child: Text('Apps Testing\nXPanca',
                style: largeFontBolds,
                textAlign: TextAlign.center,),
              ),
      
      
            ],
          )
        ],
      ),
    );
    });
  }
}