import 'package:country_pickers/country.dart';
import 'package:country_pickers/country_picker_dialog.dart';
import 'package:country_pickers/utils/utils.dart';
import 'package:flutter_showcase/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CountryCodePickTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final TextInputType keyboardType;
  const CountryCodePickTextField({
    super.key,
    required this.controller,
    this.hintText = 'Enter your mobile number here',
    this.keyboardType = TextInputType.phone,
  });

  @override
  State<CountryCodePickTextField> createState() =>
      _CountryCodePickTextFieldState();
}

class _CountryCodePickTextFieldState extends State<CountryCodePickTextField> {
  Country _selectedCountry = CountryPickerUtils.getCountryByIsoCode('AU');

  void _openCountryPickerDialog() => showDialog(
        context: context,
        builder: (context) => Theme(
          data: ThemeData(
            dialogBackgroundColor: Theme.of(context).primaryColor,
          ),
          child: CountryPickerDialog(
            titlePadding: const EdgeInsets.all(1),
            searchCursorColor: Theme.of(context).colorScheme.onPrimary,
            searchInputDecoration: InputDecoration(
              fillColor: Theme.of(context).colorScheme.onSecondary,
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
              hintText: '+61',
              suffixIcon: const Icon(Icons.search_rounded),
              suffixIconColor: Theme.of(context).colorScheme.secondary,
              hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onPrimary
                        .withOpacity(0.45),
                  ),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
            ),
            isSearchable: true,
            onValuePicked: (Country country) =>
                setState(() => _selectedCountry = country),
            priorityList: const [],
            itemBuilder: _buildDropdownItem,
          ),
        ),
      );

  Widget _buildDropdownItem(Country country) => Row(
        children: <Widget>[
          SizedBox(
            height: 20,
            width: 30,
            child: CountryPickerUtils.getDefaultFlagImage(country),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Row(
              children: [
                Text(
                  "(+${country.phoneCode})   ",
                ),
                Expanded(
                  child: Text(
                    country.name,
                  ),
                ),
              ],
            ),
          ),
        ],
      );

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 49,
          width: 80,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Theme.of(context).colorScheme.onSecondary,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Flexible(
                child: Text(
                  "+${_selectedCountry.phoneCode}",
                ),
              ),
              InkWell(
                onTap: () {
                  _openCountryPickerDialog();
                },
                child: const Icon(
                  Icons.expand_more,
                ),
              ),
            ],
          ),
        ),
        const Gap(15),
        Expanded(
          child: CommonTextFormField(
            onDisableTitle: true,
            controller: widget.controller,
            hintText: widget.hintText,
            keyboardType: widget.keyboardType,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
          ),
        ),
      ],
    );
  }
}
