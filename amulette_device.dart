import 'package:flutter/material.dart';

class AmuletteDevice extends StatefulWidget {
  final String deviceName;
  final String iconImagePath;

  const AmuletteDevice({
    super.key,
    required this.deviceName,
    this.iconImagePath = 'assets/images/mobile.png',
  });

  @override
  State<AmuletteDevice> createState() => _AmuletteDeviceState();
}

class _AmuletteDeviceState extends State<AmuletteDevice> {
  bool isTapped = false;
  @override
  void initState() {
    super.initState();
    isTapped = false;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isTapped = !isTapped;
        });

        debugPrint(
            "Tapped on ${widget.deviceName}  and isTapped Value is: $isTapped");
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        margin: EdgeInsets.all(12),
        decoration: BoxDecoration(
            border: Border.all(
                color: isTapped == true ? Colors.green : Color(0xFFD1D5DB),
                width: 1),
            borderRadius: BorderRadius.all(Radius.circular(8))),
        child: Row(
          children: [
            // Icon(Icons.bluetooth_audio, size: 40),
            Image.asset(widget.iconImagePath),
            SizedBox(width: 20),
            Expanded(
                child: Text(
              widget.deviceName,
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
    );
  }
}
