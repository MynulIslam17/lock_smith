import 'package:flutter/material.dart';
import 'package:lock_smith_car_service/core/constants/app_colors.dart';

class CustomTextField extends StatefulWidget {
  final AutovalidateMode ? autoValidateMode;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final bool isObscureText;
  final String obscuringCharacter;
  final Color? fillColor;
  final Color? borderColor;
  final Color? hintTextColor;
  final Widget? prefixIcon;
  final String? labelText; // Internal floating label
  final String? hintText;
  final double? contentPaddingHorizontal;
  final double? contentPaddingVertical;
  final int? maxLine;
  final double? fontSize;
  final Widget? suffixIcon;
  final FormFieldValidator<String>? validator;
  final bool isPassword;
  final bool readOnly;
  final double? borderRadius;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final TextInputAction? textInputAction;
  final String? title; // The Label above the field
  final TextStyle? titleStyle;
  final FocusNode? focusNode;
  final String? errorText;

  const CustomTextField({
    super.key,
    this.contentPaddingHorizontal,
    this.contentPaddingVertical,
    this.hintText,
    this.textInputAction,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLine,
    this.validator,
    this.hintTextColor,
    this.borderColor,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.isObscureText = false,
    this.obscuringCharacter = '•',
    this.fillColor,
    this.fontSize,
    this.labelText,
    this.isPassword = false,
    this.readOnly = false,
    this.borderRadius,
    this.onTap,
    this.onChanged,
    this.title,
    this.titleStyle,
    this.focusNode,
    this.errorText,
    this.autoValidateMode,

  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    // Initialize obscure text based on whether it's a password field
    _obscureText = widget.isPassword ? true : widget.isObscureText;
  }

  void _toggleObscureText() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // --- The Integrated Title/Label ---
        if (widget.title != null) ...[
          Text(
            widget.title!,
            style: widget.titleStyle ?? const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 14),
        ],

        // --- The Actual Input Field ---
        TextFormField(
          onChanged: widget.onChanged,
          onTap: widget.onTap,
          focusNode: widget.focusNode,
          readOnly: widget.readOnly,
          controller: widget.controller,
          keyboardType: widget.keyboardType,
          obscuringCharacter: widget.obscuringCharacter,
          autovalidateMode: widget.autoValidateMode ?? AutovalidateMode.disabled,
          maxLines: widget.maxLine ?? 1,
          textInputAction: widget.textInputAction,
          validator: widget.validator,
          cursorColor: Colors.black,
          obscureText: _obscureText,
          style: TextStyle(
            color: Colors.black,
            fontSize: widget.fontSize ?? 14,
          ),
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(
              horizontal: widget.contentPaddingHorizontal ?? 16,
              vertical: widget.contentPaddingVertical ?? 16,
            ),
            fillColor: widget.fillColor ?? Colors.grey.withOpacity(0.05),
            filled: true,
            prefixIcon: widget.prefixIcon != null
                ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: widget.prefixIcon,
            )
                : null,
            suffixIcon: _buildSuffixIcon(),
            prefixIconConstraints: const BoxConstraints(minWidth: 45),
            labelText: widget.labelText,
            hintText: widget.hintText,
            hintStyle: TextStyle(
              color: widget.hintTextColor ?? const Color(0xFF999999),
              fontSize: widget.fontSize ?? 14,
            ),
            // Border logic
            focusedBorder: _buildBorder(widget.borderColor ?? Colors.blue),
            enabledBorder: _buildBorder(widget.borderColor ?? AppColors.black200),
            errorBorder: _buildBorder(Colors.red),
            focusedErrorBorder: _buildBorder(Colors.red),
            errorText: widget.errorText,
            errorStyle: const TextStyle(fontSize: 12, color: Colors.red),
          ),
        ),
      ],
    );
  }

  Widget? _buildSuffixIcon() {
    if (widget.isPassword) {
      return IconButton(
        onPressed: _toggleObscureText,
        icon: Icon(
          _obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          color: Colors.grey,
          size: 20,
        ),
      );
    }
    return widget.suffixIcon;
  }

  OutlineInputBorder _buildBorder(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
      borderSide: BorderSide(color: color, width: 1.2),
    );
  }
}