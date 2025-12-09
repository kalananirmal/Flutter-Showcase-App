import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_showcase/utils/utils.dart';

class DatePickerTextField extends StatefulWidget {
  const DatePickerTextField({
    super.key,
    required this.controller,
    this.readOnly = true,
    this.title = 'Date of Birth',
    this.hintText = 'Select',
    this.validator,
  });
  final TextEditingController controller;
  final bool readOnly;
  final String title;
  final String hintText;
  final FormFieldValidator? validator;

  @override
  State<DatePickerTextField> createState() => _DatePickerTextFieldState();
}

class _DatePickerTextFieldState extends State<DatePickerTextField> {
  DateTime? _dateOfBirth;

  @override
  Widget build(BuildContext context) {
    return CommonTextFormField(
      title: widget.title,
      hintText: widget.hintText,
      controller: widget.controller,
      readOnly: widget.readOnly,
      onTap: () {
        pickDateOfBirth(context);
      },
      suffixIcon: IconButton(
        onPressed: () {
          pickDateOfBirth(context);
        },
        icon: Icon(
          Icons.calendar_month_rounded,
          color: Theme.of(context).colorScheme.secondary,
        ),
      ),
      validator: widget.validator,
    );
  }

  Future<void> pickDateOfBirth(BuildContext context) async {
    final initialDate = DateTime.now();
    final newDate = await showDatePicker(
      context: context,
      initialDate: _dateOfBirth ?? initialDate,
      firstDate: DateTime(1940),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: ThemeData().copyWith(
          colorScheme: ColorScheme.light(
            primary: Theme.of(context).colorScheme.secondary,
          ),
        ),
        child: child ?? const Text(''),
      ),
    );

    if (newDate == null) {
      return;
    }
    setState(() {
      _dateOfBirth = newDate;
      String dob = DateFormat('yyyy-MM-dd').format(newDate);
      widget.controller.text = dob;
    });
  }
}
