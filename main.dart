import 'package:flutter/material.dart';

import 'amulette.dart';
import 'bkash.dart';
import 'bkash2.dart';

void main() {
  runApp(const BUCSE());
}

class BUCSE extends StatelessWidget {
  const BUCSE({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: Bkash2(),
      home: Amulette(),
    );
  }
}
