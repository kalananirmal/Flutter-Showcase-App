import 'package:flutter_showcase/utils/utils.dart';
import 'package:flutter/material.dart';

class ProfileDetails extends StatefulWidget {
  final PageController pageController;
  const ProfileDetails({super.key, required this.pageController});

  @override
  State<ProfileDetails> createState() => _ProfileDetailsState();
}

class _ProfileDetailsState extends State<ProfileDetails> {
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _locationController;
  late final TextEditingController _dateOfBirthController;
  late final TextEditingController _mobileNumberController;

  @override
  void initState() {
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _locationController = TextEditingController();
    _dateOfBirthController = TextEditingController();
    _mobileNumberController = TextEditingController();

    super.initState();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _locationController.dispose();
    _dateOfBirthController.dispose();
    _mobileNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExtendedColumn(
      padding: EdgeInsets.zero,
      children: [
        const RelativeGap(mainAxisExtent: 0.028),
        CommonTextFormField(
          controller: _firstNameController,
          textInputAction: TextInputAction.next,
          textCapitalization: TextCapitalization.sentences,
          title: 'First Name',
          hintText: 'Enter your first name here',
        ),
        const Gap(16),
        CommonTextFormField(
          controller: _lastNameController,
          textInputAction: TextInputAction.next,
          textCapitalization: TextCapitalization.sentences,
          title: 'Last Name',
          hintText: 'Enter your last name here',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your last  name';
            }
            return null;
          },
        ),
        const Gap(16),
        CommonTextFormField(
          controller: _locationController,
          textInputAction: TextInputAction.next,
          textCapitalization: TextCapitalization.sentences,
          title: 'Location',
          hintText: 'Enter your location here',
        ),
        const Gap(16),
        const Text('Mobile Number'),
        const Gap(8),
        CountryCodePickTextField(controller: _mobileNumberController),
        const Gap(16),
        DatePickerTextField(
          controller: _dateOfBirthController,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please choose your date of birth';
            }
            return null;
          },
        ),
        const Gap(32),
        Center(
          child: ElevatedButton(
            onPressed: () {
              final firstName = _firstNameController.text.trim();
              if (firstName.isEmpty) {
                appAdaptiveDialog(
                  context: context,
                  title: 'Info',
                  content: 'Please enter your first name',
                );
                return;
              }
              final lastName = _lastNameController.text.trim();
              if (lastName.isEmpty) {
                appAdaptiveDialog(
                  context: context,
                  title: 'Info',
                  content: 'Please enter your last name',
                );
                return;
              }
              widget.pageController.nextPage(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            },
            child: const Text('Continue'),
          ),
        ),
        const RelativeGap(mainAxisExtent: 0.04),
      ],
    );
  }
}
