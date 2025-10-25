import 'package:flutter/material.dart';

class MyWidget extends AnimatedWidget {
  MyWidget({Key? key, required Animation<double> animation})
    : super(key: key, listenable: animation);
  @override
  Widget build(BuildContext context) {
    final animation = listenable as Animation<double>;
    return Transform.rotate(angle: animation.value, child: Text('hello world'));
  }
}
