import 'package:flutter/material.dart';

class Logo1 extends StatelessWidget {
  const Logo1({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 84,
      width: 84,
      decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(84 * 2))),
      child: const Center(
          child: Text(
        'Logo',
        style: TextStyle(fontSize: 24),
      )),
    );
  }
}
