import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomFormTextField extends StatelessWidget {
  CustomFormTextField({super.key, this.hintText, this.onChanged,
   this.obscureText = false});
  
  final String? hintText;
  final Function(String)? onChanged;
  bool? obscureText ;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText!,
      validator: (data) {
        if (data == null || data.isEmpty) {
          return 'Field is required';
        }
        return null;
      },
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(
          color:Color.fromARGB(255, 232, 238, 237),
        ),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color:Color(0xFFD3DAD9),
          ),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color:Color.fromARGB(255, 157, 175, 173),
          ),
        ),
      ),
    );
  }
}
