

import 'package:material_ui/material_ui.dart';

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

  OutlineInputBorder _border(
    Color color, {
    double width = 1.2,
  }) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: color,
        width: width,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.label,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Color(0xFF102B50),
          ),
        ),

        const SizedBox(height: 6),

        TextFormField(
          controller: widget.controller,
          keyboardType: widget.keyboardType,
          obscureText: widget.isObscure && !isPasswordVisible,
          style: const TextStyle(
            fontSize: 15,
            color: Color(0xFF102B50),
          ),
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: const TextStyle(
              fontSize: 14,
              color: Color(0xFF8A99A8),
            ),
            filled: true,
            fillColor: Colors.white,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            errorMaxLines: 2,
            errorStyle: const TextStyle(
              fontSize: 12,
              height: 1.25,
              color: Color(0xFFD32F2F),
            ),
            enabledBorder: _border(
              const Color(0xFFCBD8E6),
            ),
            focusedBorder: _border(
              const Color(0xFF3981E5),
              width: 1.8,
            ),
            errorBorder: _border(
              const Color(0xFFD32F2F),
              width: 1.4,
            ),
            focusedErrorBorder: _border(
              const Color(0xFFD32F2F),
              width: 1.8,
            ),
            suffixIcon: widget.isObscure
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        isPasswordVisible = !isPasswordVisible;
                      });
                    },
                    icon: Icon(
                      isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: const Color(0xFF6B7C8F),
                    ),
                  )
                : null,
          ),
          validator: widget.validator ??
              (value) {
                if (value == null || value.trim().isEmpty) {
                  return widget.errorText;
                }
                return null;
              },
        ),
      ],
    );
  }
}