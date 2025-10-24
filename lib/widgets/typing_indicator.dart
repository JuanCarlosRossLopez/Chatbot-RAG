import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class TypingIndicator extends StatelessWidget {
  const TypingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        SizedBox(width: 8),
        SpinKitThreeBounce(color: Colors.grey, size: 16),
        SizedBox(width: 8),
        Text('Preparando respuesta…', style: TextStyle(color: Colors.grey)),
      ],
    );
  }
}
