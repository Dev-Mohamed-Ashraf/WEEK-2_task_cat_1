import 'package:flutter/material.dart';
import 'package:week_tow/theme/app_colors.dart';

class CustomAuthField extends StatefulWidget {
  final bool? isPassword;
  final bool? isName;
  final bool? isPhone;
  final TextEditingController? controller;
  final String? hintText;
  final IconData? prefixIcon;
  final String? Function(String?)? validator;

  const CustomAuthField({
    super.key,
    this.isPassword,
    this.isName,
    this.isPhone,
    this.controller,
    this.hintText,
    this.prefixIcon,
    this.validator,
  });

  @override
  State<CustomAuthField> createState() => _CustomAuthFieldState();
}

class _CustomAuthFieldState extends State<CustomAuthField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    final bool isPasswordType = widget.isPassword == true;
    final bool isNameType = widget.isName == true;
    final bool isPhoneType = widget.isPhone == true;

    return TextFormField(
      controller: widget.controller,
      obscureText: isPasswordType ? _obscureText : false,
      keyboardType: isPhoneType
          ? TextInputType.phone
          : (isPasswordType
                ? TextInputType.text
                : (isNameType
                      ? TextInputType.name
                      : TextInputType.emailAddress)),

      validator:
          widget.validator ??
          (value) {
            if (value == null || value.isEmpty) {
              return "هذا الحقل مطلوب";
            }
            if (!isPasswordType &&
                !isNameType &&
                !isPhoneType &&
                !value.contains('@')) {
              return "يرجى إدخال بريد إلكتروني صحيح";
            }
            if (isPasswordType && value.length < 6) {
              return "كلمة المرور يجب أن تكون 6 أحرف على الأقل";
            }
            if (isPhoneType && value.length < 10) {
              return "رقم الهاتف غير صحيح";
            }
            return null;
          },

      decoration: InputDecoration(
        hintText: widget.hintText ?? (isPasswordType ? "Password" : "Email"),
        prefixIcon: Icon(
          widget.prefixIcon ??
              (isPasswordType ? Icons.lock_outline : Icons.email_outlined),
        ),

        suffixIcon: isPasswordType
            ? IconButton(
                icon: Icon(
                  _obscureText ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () => setState(() => _obscureText = !_obscureText),
              )
            : null,

        filled: true,
        fillColor: AppColors.blue0,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
      ),
    );
  }
}
