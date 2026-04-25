import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final bool obscure;
  final Function(String) onChanged;
  final String? Function(String?) validator;
  final Widget? suffix;

  const CustomTextField({
    required this.label,
    this.obscure = false,
    required this.onChanged,
    required this.validator,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        suffixIcon: suffix,
      ),
      validator: validator,
      onChanged: onChanged,
    );
  }
}
