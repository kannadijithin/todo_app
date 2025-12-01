import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'colors/colortheme.dart';
import 'Image/imagepic.dart';
import 'main.dart';

class LoginScreenPage extends StatefulWidget {
  const LoginScreenPage({super.key});

  @override
  State<LoginScreenPage> createState() => _LoginScreenPageState();
}

class _LoginScreenPageState extends State<LoginScreenPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colortheme.backgrounf,
      body: Column(
        children: [
          Container(
            height: w*0.5,
            width: w*1,
            child: Stack(
              children: [
                Positioned(
                  child: Container(
                    height: w * 0.5,
                    width: w * 0.6,
                    child: Image.asset(imagepic.splash,fit: BoxFit.fill,), // optional
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: w*0.1,),
          Text("Welcome back",style:
          TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: w*0.05,
          ),),
          SizedBox(
            height: w*0.1,
          ),
          Container(
            height: w*0.4,
            width: w*1,
            child: SvgPicture.asset(imagepic.log2)
          ),
          SizedBox(height:w*0.1 ,),

          Padding(
            padding:  EdgeInsets.all(w*0.02),
            child: Container(
              height: w*0.5,
              width: w*0.9,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [

                  Container(
                    height: w*0.15,
                    width: w*0.9,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(w*0.1),
                        color: Colors.white
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                          contentPadding: EdgeInsets.all(w*0.05),
                          hintText: "Enter Your Email",
                          hintStyle: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: w*0.035
                          ),
                          border: InputBorder.none
                      ),
                    ),
                  ),
                  Container(
                    height: w*0.15,
                    width: w*0.9,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(w*0.1),
                      color: Colors.white
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.all(w*0.05),
                        hintText: "Enter Password",
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: w*0.035
                        ),
                        border: InputBorder.none
                      ),
                    ),
                  ),
                 Text("Forgot Password ?",style: TextStyle(

                     color: colortheme.buttons,
                     fontWeight: FontWeight.w400,fontSize: w*0.035),),
                ],
              ),
            ),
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
                child: Text("Login",
                  style: TextStyle(color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: w*0.05),textAlign: TextAlign.center,),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: w*0.1,
                width: w*0.5,
                child: Text("Already have an account ?",
                  style: TextStyle(color: Colors.black,
                      fontWeight: FontWeight.w400,
                      fontSize: w*0.04),textAlign: TextAlign.center,),
              ),
              Container(
                height: w*0.1,
                width: w*0.15,
                child: Text("Sign Up",
                  style: TextStyle(color:colortheme.buttons,
                      fontWeight: FontWeight.w400,
                      fontSize: w*0.04),textAlign: TextAlign.center,),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

