import 'package:flutter/material.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.label,
    required this.hintText,
    required this.keyboardType,
    this.ispassword = false, this.validator,
  });

  final TextEditingController controller;
  final String label;
  final String hintText;
  final TextInputType keyboardType;
  final bool ispassword;
  final FormFieldValidator<String?>? validator;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool isValidEmail = false;
  bool isVisiablePassword = true;
  RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 1),
            blurRadius: 8,
            spreadRadius: 0,
            color: Color(0x0D000000),
          ),
        ],
      ),
      child: TextFormField(
        validator: widget.validator,
        controller: widget.controller,
        onChanged: (value) {
          if (!widget.ispassword) {
            setState(() {
              isValidEmail = emailRegex.hasMatch(value);
            });
          }
        },
        obscureText: widget.ispassword ? !isVisiablePassword : false,
        style: TextStyle(fontSize: 20, color: Colors.black),
        keyboardType: widget.keyboardType,
        decoration: InputDecoration(
          fillColor: Colors.white,
          filled: true,
          labelText: widget.label,
          labelStyle: TextStyle(color: Colors.grey),
          hintText: widget.hintText,
          hintStyle: TextStyle(color: Colors.blueGrey),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: BorderSide(color: Colors.red, width: 2),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: .none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: BorderSide(color: Colors.grey, width: 2),
          ),
          suffixIcon: widget.ispassword
              ? IconButton(
                  onPressed: () {
                    setState(() {
                      isVisiablePassword = !isVisiablePassword;
                    });
                  },
                  icon: Icon(
                    isVisiablePassword
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                )
              : isValidEmail
              ? Icon(Icons.check, color: Colors.green)
              : Icon(Icons.close, color: Colors.red),
        ),
      ),
    );
  }
}
