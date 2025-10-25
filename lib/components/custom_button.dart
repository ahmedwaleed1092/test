import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomButton extends StatelessWidget {
  CustomButton({super.key, required this.title});
  String title;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      child: Text(
        '$title',
        style: TextStyle(fontSize: 22, color: Colors.white),
      ),
      style: ElevatedButton.styleFrom(
        fixedSize: Size(400, 50),
        backgroundColor: Color(0xFF1877F2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
