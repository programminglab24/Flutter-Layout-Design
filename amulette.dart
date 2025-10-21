import 'package:flutter/material.dart';

import 'amulette_device.dart';

class Amulette extends StatelessWidget {
  const Amulette({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            floatingActionButton:FloatingActionButton(
            onPressed: (){},
            child: Icon(Icons.access_alarms),
          ),
            appBar: AppBar(
              backgroundColor: Colors.white,
              // : Colors.black,
              elevation: 3,
              shadowColor: Colors.grey.withOpacity(0.5),
              title: Center(child: Text("Pairing")),
              centerTitle: true,
              leading: Container(
                  margin: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.grey, width: 2),
                      borderRadius: BorderRadius.all(Radius.circular(8))),
                  child: Icon(Icons.arrow_back_ios_new,
                      size: 20, color: Colors.grey)),
              shape: RoundedRectangleBorder(
                  side: BorderSide(
                      color: const Color.fromARGB(255, 245, 245, 245),
                      width: 1),
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(20),
                  )),
            ),
            body: Container(
              // color: Colors.amberAccent,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 50),
                    Column(
                      children: [
                        Text("SELECT DEVICE",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            )),
                        SizedBox(height: 20),
                        Text(
                          "Select the device you want to pair",
                          style: TextStyle(color: Color(0xFF757575)),
                        ),
                        SizedBox(height: 40),
                        Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 12, horizontal: 16),
                          margin: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                              border: Border.all(
                                  color: Color(0xFFD1D5DB), width: 1),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(8))),
                          child: Row(
                            children: [
                              // Icon(Icons.bluetooth_audio, size: 40),
                              Image.asset('assets/images/mobile.png'),
                              SizedBox(width: 20),
                              Expanded(
                                  child: Text(
                                "Amulette Uid1234",
                                style: TextStyle(color: Color(0xFF757575)),
                              )),
                              Icon(
                                Icons.arrow_forward_ios,
                                size: 18,
                                color: Color(0xFFF65F19),
                              )
                            ],
                          ),
                        ),
                        AmuletteDevice(deviceName: 'Amulette Uid1234',),
                        AmuletteDevice(deviceName: 'Amulette Uid1234',),
                        AmuletteDevice(deviceName: 'Amulette 3453',),
                        AmuletteDevice(deviceName: 'Amulette Uid1235 (Personal)',),
                        // amuletteDevice(
                        //     deviceName: "Amulette Uid1234",
                        //     iconImagePath: 'assets/images/mobile.png'),
                        // amuletteDevice(
                        //     deviceName: "Amulette Uid1234",
                        //     iconImagePath: 'assets/images/mobile.png'),
                        // amuletteDevice(
                        //     deviceName: "Amulette Uid1235(Personal)",
                        //     iconImagePath: 'assets/images/mobile.png'),
                      ],
                    )
                  ],
                ),
              ),
            )));
  }

  Widget amuletteDevice(
      {required String deviceName,
      String iconImagePath = 'assets/images/mobile.png'}) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      margin: EdgeInsets.all(12),
      decoration: BoxDecoration(
          border: Border.all(color: Color(0xFFD1D5DB), width: 1),
          borderRadius: BorderRadius.all(Radius.circular(8))),
      child: Row(
        children: [
          // Icon(Icons.bluetooth_audio, size: 40),
          Image.asset(iconImagePath),
          SizedBox(width: 20),
          Expanded(
              child: Text(
            deviceName,
            style: TextStyle(color: Color(0xFF757575)),
          )),
          Icon(
            Icons.arrow_forward_ios,
            size: 18,
            color: Color(0xFFF65F19),
          )
        ],
      ),
    );
  }
}
