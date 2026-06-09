import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.hintText,
    required this.onChanged,
    this.obscureText = false,
    this.keyboardType,
    this.validator,
  });

  final String hintText;
  final void Function(String) onChanged;
  final bool obscureText;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: keyboardType,
      obscureText: obscureText,
      validator: validator ??
          (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Field is required';
            }
            return null;
          },
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey[400]),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF00BFA5)),
        ),
        border: const OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF00BFA5)),
        ),
      ),
      style: const TextStyle(color: Colors.black87),
    );
  }
}