import 'package:flutter/material.dart';

class Bkash extends StatelessWidget {
  const Bkash({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.pinkAccent,
              title: Text("Payment", style: TextStyle(color: Colors.white)),
              centerTitle: true,
              leading: Icon(
                Icons.arrow_back,
                color: Colors.white,
              ),
              actions: [Image.asset('assets/images/bkash_logo.jpg')],
            ),
            body: Column(
              children: [
                Container(
                  // color: Colors.pinkAccent,
                  child: Row(
                    // mainAxisAlignment: MainAxisAlignment.s,
                    children: [
                      Expanded(
                        flex: 100,
                        child: Container(
                          // color: Colors.yellow,
                          child: Column(
                            children: [
                            Container(
                              color: Colors.green,
                              height: 50,
                            ),
                            Container(
                              color: Colors.yellow,
                              height: 50,
                            ),
                         
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 100,
                        child: Container(
                          // color: Colors.red,
                          child: Column(
                            children: [
                             Container(
                              color: Colors.red,
                              height: 50,
                              
                             ),
                             Container(
                              color: Colors.pink,
                               height: 50,
                              
                             )
                             
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                )
              ],
            )));
  }
}
