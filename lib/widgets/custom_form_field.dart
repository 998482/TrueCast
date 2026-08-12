import 'package:flutter/material.dart';

class CustomFormField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final Image? prefixicon;
  final IconButton? suffixIcon;
  final Color color;
  final bool obscuretext;

  final String? Function(String?)? validator;

  const CustomFormField({
    super.key,
    required this.controller,
    required this.hintText,
    this.prefixicon,
    this.suffixIcon,
    required this.color,
    required this.obscuretext,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscuretext,
      maxLines: 1,
      style: TextStyle(color: Color(0xFFFFFFFF)),

      validator: validator,

      decoration: InputDecoration(
        hintText: hintText,

        hintStyle: const TextStyle(color: Color(0xFFFFFFFF)),
        prefixIcon: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: prefixicon!=null?prefixicon:null,
        ),
        suffixIcon: suffixIcon != null ? suffixIcon : null,
        filled: true,

        fillColor: color,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFFDBE7E8)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFFDBE7E8)),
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
