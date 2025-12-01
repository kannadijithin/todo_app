import 'package:flutter/material.dart';
import 'package:todo_app/colors/colortheme.dart';

import 'Image/imagepic.dart';
import 'main.dart';

class RegistrationScreenPage extends StatefulWidget {
  const RegistrationScreenPage({super.key});

  @override
  State<RegistrationScreenPage> createState() => _RegistrationScreenPageState();
}

class _RegistrationScreenPageState extends State<RegistrationScreenPage> {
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
          Text("Welcome to Onboard!",style:
          TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: w*0.04,
          ),),
          SizedBox(
            height: w*0.1,
          ),
          Text(textAlign: TextAlign.center,"Let’s help to meet up your\n tasks.",style:
            TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: w*0.03,


            ),),
          Padding(
            padding:  EdgeInsets.all(w*0.02),
            child: Container(
              height: w*0.9,
              width: w*0.9,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextFormField(
                    keyboardType: TextInputType.number,
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(w*0.1),
                      ),
                      label: Text(
                        "Mobile",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                    validator: (value) => value == null || value.isEmpty
                        ? 'Enter mobile number'
                        : null,
                  ),
                  TextFormField(
                    keyboardType: TextInputType.number,
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(w*0.1)),
                      label: Text(
                        "Mobile",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                    validator: (value) => value == null || value.isEmpty
                        ? 'Enter mobile number'
                        : null,
                  ),
                  TextFormField(
                    keyboardType: TextInputType.number,
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(w*0.1)
                      ),
                      label: Text(
                        "Mobile",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                    validator: (value) => value == null || value.isEmpty
                        ? 'Enter mobile number'
                        : null,
                  ),
                  TextFormField(
                    keyboardType: TextInputType.number,
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(w*0.1)
                      ),
                      label: Text(
                        "Mobile",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                    validator: (value) => value == null || value.isEmpty
                        ? 'Enter mobile number'
                        : null,
                  ),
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
                child: Text("Register",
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
                child: Text("Sign In",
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
