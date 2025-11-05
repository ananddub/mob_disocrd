import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AuthTextInput extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final String hintText;
  final TextInputType keyboardType;
  final bool isPassword;
  final String? errorText;
  final void Function(String)? onChanged;

  const AuthTextInput({
    super.key,
    required this.labelText,
    required this.controller,
    required this.hintText,
    this.keyboardType = TextInputType.text,
    this.isPassword = false,
    this.errorText,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(labelText, textAlign: TextAlign.left),
        SizedBox(height: 5.h),
        TextField(
          controller: controller,
          obscureText: isPassword,
          onChanged: onChanged,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            hintText: hintText,
            errorText: errorText,
          ),
          keyboardType: keyboardType,
        ),
      ],
    );
  }
}
