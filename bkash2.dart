import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Bkash2 extends StatelessWidget {
  const Bkash2({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          // floatingActionButton:FloatingActionButton(
          //   onPressed: (){},
          //   child: Icon(Icons.access_alarms),
          // ),
            body: Container(
      color: Colors.deepPurple,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            flex: 7,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
              child: Row(
                // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Container(
                            color: Colors.cyan,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: double.infinity,

                                  decoration: const BoxDecoration(
                                    color: Colors.green,
                                    // borderRadius: BorderRadius.all(Radius.circular(20)),
                                    // border:Border.symmetric( horizontal: BorderSide(color: Colors.pinkAccent,width: 5),vertical: BorderSide(color: Colors.amber,width: 5))
                                  ),
                                  // height: 50,
                                  child: Center(child: Text("Green")),
                                ),
                                Container(
                                  width: double.infinity,
                                  color: Colors.yellow,
                                  // height: 50,
                                  child: Center(child: Text("Yellow")),
                                )
                              ],
                            ),
                          ),
                        ),
                        Text("CSE8"),
                        Expanded(
                          child: Container(
                            color: Colors.brown,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  color: Colors.red,
                                  // height: 100,
                                  width: double.infinity,
                                  // height: 50,
                                  child: Center(child: Text("Red")),
                                ),
                                Container(
                                  color: Colors.pink,
                                  width: double.infinity,
                                  // height: 50,
                                  child: Center(child: Text("Pink")),
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          Expanded(
              flex: 3,
              child: Container(
                  color: Colors.limeAccent,
                  child: Center(child: Text("BUCSE"))))
        ],
      ),
    )));
  }
}
