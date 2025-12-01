import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'colors/colortheme.dart';
import 'Image/imagepic.dart';
import 'main.dart';

class DashboardScreenPage extends StatefulWidget {
  const DashboardScreenPage({super.key});

  @override
  State<DashboardScreenPage> createState() => _DashboardScreenPageState();
}

class _DashboardScreenPageState extends State<DashboardScreenPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colortheme.backgrounf,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: w * 0.8,
              width: w * 1,
              color: colortheme.buttons,
              child: Stack(
                children: [
                  Positioned(
                    top: w * 0.01,
                    child: Container(
                      height: w * 0.5,
                      width: w * 0.6,
                      child: SvgPicture.asset(
                        imagepic.splash2,
                        fit: BoxFit.fill,
                      ), // optional
                    ),
                  ),
                  Positioned(
                      top: w * 0.4,
                      left: w * 0.35,
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: w * 0.15,
                      )),
                  Positioned(
                      top: w * 0.72,
                      left: w * 0.25,
                      child: Text(
                        "Welcome Jeegar goyani",
                        style: TextStyle(
                            fontSize: w * 0.045,
                            color: Colors.white,
                            fontWeight: FontWeight.w700),
                      ))
                ],
              ),
            ),
            SizedBox(
              height: w * 0.1,
              child: Center(
                  child: Text(
                "Good Afternoon",
                style:
                    TextStyle(fontWeight: FontWeight.w600, fontSize: w * 0.035),
              )),
            ),
            Container(
              height: w * 0.4,
              width: w * 1,
              child: SvgPicture.asset(imagepic.clock),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: w * 0.04),
                  child: Text(
                    "Task list",
                    style: TextStyle(
                        fontSize: w * 0.04, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(w * 0.03),
              child: Container(
                height: w * 0.9,
                width: w * 1,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: Offset(0, 3), // changes position of shadow
                    ),
                  ],
                  borderRadius: BorderRadius.circular(w * 0.02),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(w * 0.03),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Daily Task",
                            style: TextStyle(
                              fontSize: w * 0.035,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Icon(
                            Icons.add,
                            size: w * 0.09,
                            color: colortheme.buttons,
                          )
                        ],
                      ),
                    ),
                    Container(
                      height: w * 0.63,
                      width: w * 1,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Checkbox(
                                value: true,
                                onChanged: (value) {},
                                activeColor: colortheme.buttons,
                                overlayColor:
                                    MaterialStatePropertyAll(Colors.black),
                                side: BorderSide(
                                  color: Colors.black,
                                  width: 2,
                                ),
                              ),
                              Text("Learning Programming by 12PM"),
                            ],
                          ),
                          Row(
                            children: [
                              Checkbox(
                                value: false,
                                onChanged: (value) {},
                                activeColor: colortheme.buttons,
                                overlayColor:
                                    MaterialStatePropertyAll(Colors.black),
                                side: BorderSide(
                                  color: Colors.black,
                                  width: 2,
                                ),
                              ),
                              Text("Learn how to cook by 1PM"),
                            ],
                          ),
                          Row(
                            children: [
                              Checkbox(
                                value: false,
                                onChanged: (value) {},
                              ),
                              Text("Learn how to play at 2PM"),
                            ],
                          ),
                          Row(
                            children: [
                              Checkbox(
                                value: false,
                                onChanged: (value) {},
                              ),
                              Text("Have lunch at 4PM"),
                            ],
                          ),
                          Row(
                            children: [
                              Checkbox(
                                value: false,
                                onChanged: (value) {},
                              ),
                              Text("Going to travel 6PM"),
                            ],
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
