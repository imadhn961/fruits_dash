import 'package:flutter/material.dart';
import 'package:fruits_dashboard/core/utils/app_text_styles.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.hintText,
    required this.textInputType,
    this.suffixIcon,
    this.isObscure,
    // required this.formKey,
    this.onFieldSubmitted,
    required this.maxLines,
  });
  final String hintText;
  final TextInputType textInputType;
  final Widget? suffixIcon;
  final bool? isObscure;
  final int maxLines;

  final void Function(String?)? onFieldSubmitted;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: maxLines,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Required';
        }
        return null;
      },
      onSaved: onFieldSubmitted,
      keyboardType: textInputType,
      decoration: InputDecoration(
        suffixIconColor: const Color(0xFFC9CECF),
        suffixIcon: suffixIcon,
        fillColor: const Color(0xFFF9FAFA),
        filled: true,
        hint: Text(
          hintText,
          style: TextStyles.bold13.copyWith(color: const Color(0xFF949D9E)),
        ),
        enabledBorder: buildOutlineInputBorder(),
        focusedBorder: buildOutlineInputBorder(),
        errorBorder: buildOutlineInputBorder().copyWith(
          borderSide: const BorderSide(color: Color(0xFFDB2E0B)),
        ),
      ),
      obscureText: isObscure ?? false,
    );
  }
}

OutlineInputBorder buildOutlineInputBorder() {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(4),
    borderSide: const BorderSide(color: Color(0xFFE6E9EA), width: 1),
  );
}
