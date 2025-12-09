import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';

class CommonTextFormField extends StatelessWidget {
  const CommonTextFormField({
    super.key,
    this.controller,
    this.title = '',
    this.hintText = '',
    this.obscureText = false,
    this.errorText,
    this.keyboardType,
    this.maxLines,
    this.maxLength,
    this.onDisableTitle = false,
    this.prefixIcon,
    this.readOnly = false,
    this.onEditCompleted,
    this.onChanged,
    this.suffixIcon,
    this.inFroPopUp,
    this.focusNode,
    this.counterStyle,
    this.counter,
    this.counterText,
    this.inputFormatters,
    this.textCapitalization,
    this.onTap,
    this.minLine,
    this.contentPaddingVertical,
    this.enabledBorder,
    this.outlineBorderColor,
    this.autofocus = false,
    this.textInputAction,
    this.fillColor,
    this.hintTextStyle,
    this.onFieldSubmitted,
    this.validator,
    this.autoValidateMode,
    this.searchTextField = false,
  });

  final TextEditingController? controller;
  final String title;
  final String hintText;
  final bool obscureText;
  final String? errorText;
  final TextInputType? keyboardType;
  final int? maxLines;
  final int? maxLength;
  final int? minLine;
  final bool autofocus;
  final bool onDisableTitle;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool readOnly;
  final VoidCallback? onEditCompleted;
  final ValueChanged<String>? onChanged;
  final Widget? counter;
  final String? counterText;
  final Widget? inFroPopUp;
  final FocusNode? focusNode;
  final TextStyle? counterStyle;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization? textCapitalization;
  final VoidCallback? onTap;
  final double? contentPaddingVertical;
  final InputBorder? enabledBorder;
  final Color? outlineBorderColor;
  final TextInputAction? textInputAction;
  final Color? fillColor;
  final TextStyle? hintTextStyle;
  final void Function(dynamic value)? onFieldSubmitted;
  final FormFieldValidator<String>? validator;
  final AutovalidateMode? autoValidateMode;
  final bool searchTextField;
  @override
  Widget build(BuildContext context) {
    if (searchTextField) {
      return TextFormField(
        controller: controller,
        cursorColor: Theme.of(context).colorScheme.onPrimary,
        decoration: InputDecoration(
          fillColor: Theme.of(context).colorScheme.primary.withOpacity(0.15),
          filled: true,
          border: OutlineInputBorder(
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.onSecondary,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(6),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.onSecondary,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(6),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.onSecondary,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(
              6,
            ),
          ),
          counterStyle: const TextStyle(color: Colors.transparent),
          hintText: 'Search',
          hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSecondary,
                fontWeight: FontWeight.w600,
              ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16,
            vertical: contentPaddingVertical ?? 13,
          ),
          errorText: errorText,
          suffixIcon: const Icon(Icons.search),
          suffixIconColor: Theme.of(context).primaryColor,
          prefixIcon: prefixIcon,
        ),
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          !onDisableTitle
              ? Row(
                  children: [
                    Row(
                      children: [
                        Text(title),
                      ],
                    ),
                  ],
                )
              : const SizedBox(),
          Gap(!onDisableTitle ? 4 : 0),
          TextFormField(
            autovalidateMode: autoValidateMode,
            onTap: onTap,
            onFieldSubmitted: onFieldSubmitted,
            cursorColor: Theme.of(context).colorScheme.onPrimary,
            focusNode: focusNode,
            autofocus: autofocus,
            controller: controller,
            textCapitalization: textCapitalization ?? TextCapitalization.none,
            obscureText: obscureText,
            textAlignVertical: TextAlignVertical.center,
            keyboardType: keyboardType,
            maxLines: maxLines ?? 1,
            maxLength: maxLength,
            minLines: minLine,
            textInputAction: textInputAction,
            inputFormatters: inputFormatters,
            readOnly: readOnly,
            decoration: InputDecoration(
              counterText: counterText,
              counter: counter,
              fillColor: fillColor ?? Theme.of(context).colorScheme.onSecondary,
              filled: true,
              border: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.transparent),
                borderRadius: BorderRadius.circular(12),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.transparent),
                borderRadius: BorderRadius.circular(12),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.transparent),
                borderRadius: BorderRadius.circular(12),
              ),
              counterStyle: const TextStyle(color: Colors.transparent),
              hintText: hintText,
              hintStyle: hintTextStyle ??
                  Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onPrimary
                            .withOpacity(0.45),
                      ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: contentPaddingVertical ?? 13,
              ),
              errorText: errorText,
              suffixIcon: suffixIcon,
              prefixIcon: prefixIcon,
            ),
            onChanged: onChanged,
            validator: validator,
            onEditingComplete: onEditCompleted,
          ),
        ],
      );
    }
  }
}

class CommonPasswordTextField extends StatelessWidget {
  const CommonPasswordTextField({
    super.key,
    required this.controller,
    required this.obscureText,
    required this.onPressedSuffixIcon,
    this.hintText,
    this.title = 'Password',
    this.validator,
  });
  final TextEditingController controller;
  final String? hintText;
  final String title;
  final bool obscureText;
  final Function(bool) onPressedSuffixIcon;
  final FormFieldValidator? validator;

  @override
  Widget build(BuildContext context) {
    return CommonTextFormField(
      autoValidateMode: AutovalidateMode.onUserInteraction,
      controller: controller,
      hintText: hintText ?? '• • • • • • • •',
      title: title,
      keyboardType: TextInputType.visiblePassword,
      obscureText: obscureText,
      suffixIcon: IconButton(
        icon: Icon(
          obscureText ? Icons.visibility_off : Icons.visibility,
          color: Theme.of(context).colorScheme.onPrimary,
        ),
        onPressed: () {
          onPressedSuffixIcon(!obscureText);
        },
      ),
      validator: validator,
    );
  }
}
