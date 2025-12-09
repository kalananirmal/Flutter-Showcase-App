import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter_showcase/utils/utils.dart';
import 'package:flutter/material.dart';

class UploadProfile extends StatefulWidget {
  final PageController pageController;
  const UploadProfile({super.key, required this.pageController});

  @override
  State<UploadProfile> createState() => _UploadProfileState();
}

class _UploadProfileState extends State<UploadProfile> {
  CroppedFile? _image;
  Future<CroppedFile?> pickImage() async {
    final result = await showModalBottomSheet<ImageSource>(
      backgroundColor: Theme.of(context).primaryColor,
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Gap(10),
          Container(
            width: 40,
            height: 5,
            decoration: common_dec(
              context: context,
              borderRadius: 20,
              color: Colors.grey.shade400,
            ),
          ),
          const Gap(20),
          ListTile(
            leading: const Icon(Icons.photo_library_outlined),
            title: const Text('Choose from library'),
            onTap: () => Navigator.of(context).pop(ImageSource.gallery),
          ),
          ListTile(
            leading: const Icon(Icons.camera_alt_outlined),
            title: const Text('Take photo'),
            onTap: () => Navigator.of(context).pop(ImageSource.camera),
          ),
          const RelativeGap(mainAxisExtent: 0.07)
        ],
      ),
    );

    if (result == null) {
      return null;
    }

    if (result == ImageSource.camera) {
      final image = await AppImageUtils.instance.takeImage();
      if (image == null) {
        return null;
      }
      return image;
    } else {
      final image = await AppImageUtils.instance.pickImage();
      if (image == null) {
        return null;
      }
      return image;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ExtendedColumn(
      padding: EdgeInsets.zero,
      crossAxisAlignment: CrossAxisAlignment.center,
      // mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const RelativeGap(mainAxisExtent: 0.09),
        _image != null
            ? SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.13,
                width: MediaQuery.sizeOf(context).width * 0.28,
                child: AppImageUtils.instance.buildImageWidget(
                  borderRadius: BorderRadius.circular(24),
                  imageFile: File(_image!.path),
                ),
              )
            : SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.13,
                width: MediaQuery.sizeOf(context).width * 0.28,
                child: DottedBorder(
                  borderType: BorderType.RRect,
                  radius: const Radius.circular(24),
                  dashPattern: const [4, 3],
                  strokeWidth: 1.5,
                  color: Theme.of(context).colorScheme.secondary,
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.onSecondary,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: IconButton(
                      iconSize: 50,
                      onPressed: () async {
                        final image = await pickImage();
                        setState(() {
                          _image = image;
                        });
                      },
                      icon: Icon(
                        Icons.file_upload_outlined,
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                  ),
                ),
              ),
        const Spacer(),
        ElevatedButton(
          onPressed: () {
            final profileImage = _image != null;
            if (!profileImage) {
              appAdaptiveDialog(
                context: context,
                title: 'Info',
                content:
                    "Please upload your profile photo. If you prefer not to add the profile photo, you can press 'Skip'.",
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
        const RelativeGap(mainAxisExtent: 0.06),
      ],
    );
  }
}
