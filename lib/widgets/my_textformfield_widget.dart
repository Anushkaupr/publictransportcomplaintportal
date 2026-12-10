
import 'package:flutter/material.dart';

class MyTextFormFieldWidget extends StatefulWidget {
  const MyTextFormFieldWidget({
    super.key,
    required this.controller,
    required this.label,
    required this.errorText,
    required this.hintText,
    this.isObscure = false,
    this.keyboardType = TextInputType.text,
    this.validator,
  });

  final TextEditingController controller;
  final String label;
  final String errorText;
  final String hintText;
  final bool isObscure;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;

  @override
  State<MyTextFormFieldWidget> createState() =>
      _MyTextFormFieldWidgetState();
}

class _MyTextFormFieldWidgetState
    extends State<MyTextFormFieldWidget> {

  bool isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),

        const SizedBox(height: 6),

        TextFormField(
          controller: widget.controller,
          keyboardType: widget.keyboardType,

          obscureText:
              widget.isObscure && !isPasswordVisible,

          decoration: InputDecoration(
            hintText: widget.hintText,

            hintStyle: const TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),

            filled: true,
            fillColor: Colors.white,

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),

            suffixIcon: widget.isObscure
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        isPasswordVisible =
                            !isPasswordVisible;
                      });
                    },
                    icon: Icon(
                      isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: Colors.grey,
                    ),
                  )
                : null,

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFF19959E),
                width: 1.5,
              ),
            ),

            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFFB02727),
              ),
            ),

            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFFB02727),
              ),
            ),
          ),

          validator: widget.validator ??
              (value) {
                if (value == null ||
                    value.trim().isEmpty) {
                  return widget.errorText;
                }

                return null;
              },
        ),
      ],
    );
  }
}
