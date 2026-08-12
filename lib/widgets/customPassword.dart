import 'package:flutter/material.dart';

class CustomPasswordField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final Image prefixicon;
  final IconButton suffixIcon;
  final Color color;
  final bool obscuretext;

  final String? Function(String?)? validator;

  const CustomPasswordField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.prefixicon,
    required this.suffixIcon,
    required this.color,
    required this.obscuretext,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
        maxLines: 1,
      obscureText: obscuretext,
      style: TextStyle(
        color: Color(0xFFFFFFFF)
      ),

      validator: validator,

      decoration: InputDecoration(
        hintText: hintText,
        
        hintStyle: const TextStyle(color: Color(0xFFFFFFFF)),
        prefixIcon:  Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: prefixicon
          ),
        suffixIcon: suffixIcon,
        filled: true,
        
        fillColor: color,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(
            color: Color(0xFFDBE7E8),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(
            color: Color(0xFFDBE7E8),
          ),
        ),
         errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFFDBE7E8)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFFDBE7E8)),
        ),
      ),
    );
  }
}