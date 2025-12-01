import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:todo_app/Image/imagepic.dart';
import 'package:todo_app/colors/colortheme.dart';

import 'main.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: w * 0.5, // FIX: give Stack height
            child: Stack(
              children: [
                Positioned(
                  top: w *0.01,
                  child: Container(
                    height: w * 0.5,
                    width: w * 0.6,
                    child: Image.asset(imagepic.splash,fit: BoxFit.fill,), // optional
                  ),
                ),
              ],
            ),
          ),
          Container(height: w*0.6,
          width: w * 1,
            child: SvgPicture.asset(imagepic.LOG),
          ),
          SizedBox(
            height: w*0.15,

          ),
          Text("Gets things with TODs,",style: TextStyle(
            fontWeight: FontWeight.bold,
          ),),
          SizedBox(
            height: w*0.05,
          ),
          Text(textAlign: TextAlign.center,"Lorem ipsum dolor sit amet\nconsectetur. Eget sit nec et\neuismod. Consequat urnan\nquam felis interdum quisque.\nMalesuada adipiscing tristique\n ut eget sed."),
          SizedBox(
            height: w*0.15,
          ),
          Padding(
            padding:  EdgeInsets.all(w*0.03),
            child: Container(
              height: w * 0.16,
              width: w * 1,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(w * 0.02),
                color: colortheme.buttons,
              ),
              child: Center(
                child: Text("Get Started",
                  style: TextStyle(color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: w*0.05),textAlign: TextAlign.center,),
              ),
            ),
          )
        ],
      ),
    );

  }
}
