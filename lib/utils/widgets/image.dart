// ignore_for_file: depend_on_referenced_packages

import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter_showcase/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:image_picker_android/image_picker_android.dart';
import 'package:image_picker_platform_interface/image_picker_platform_interface.dart';
import 'package:octo_image/octo_image.dart';
import 'package:photo_view/photo_view.dart';

/// A service provider for image utilities.
///
/// This class provides methods for picking and taking images using the device's camera or gallery.
/// It uses the `image_picker` package to handle image selection.
class AppImageUtils {
  AppImageUtils._() {
    _init();
  }
  static AppImageUtils? _instance;

  static AppImageUtils get instance {
    _instance ??= AppImageUtils._();
    return _instance!;
  }

  /// Initializes the image picker platform and sets the Android photo picker option if the platform is Android.
  void _init() {
    final imagePickerPlatform = ImagePickerPlatform.instance;
    if (imagePickerPlatform is ImagePickerAndroid) {
      imagePickerPlatform.useAndroidPhotoPicker = true;
    }
  }

  /// Picks an image from the gallery.
  /// Returns the selected image file as an [XFile] object.
  Future<CroppedFile?> pickImage() async {
    final pickedImage =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedImage == null) {
      return null;
    }
    return _cropImage(file: pickedImage);
  }

  /// Takes an image using the camera.
  /// Returns the captured image file as an [XFile] object.
  Future<CroppedFile?> takeImage() async {
    final pickedImage =
        await ImagePicker().pickImage(source: ImageSource.camera);
    if (pickedImage == null) {
      return null;
    }
    return _cropImage(file: pickedImage);
  }

  Future<CroppedFile?> _cropImage({required XFile file}) async {
    final croppedFile = await ImageCropper().cropImage(
      sourcePath: file.path,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: Colors.black,
          toolbarWidgetColor: Colors.white,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: false,
        ),
        IOSUiSettings(
          title: 'Crop Image',
          minimumAspectRatio: 1,
        ),
      ],
    );
    return croppedFile;
  }

  /// Builds an image widget based on the provided parameters.
  ///
  /// The [image] parameter is a Uint8List representing the image data.
  /// The [imageUrl] parameter is a Uri representing the URL of the image.
  /// The [imageFile] parameter is a File representing the image file.
  /// The [blurHash] parameter is a String representing the blur hash of the image.
  /// The [fit] parameter is a BoxFit enum value specifying how the image should be fitted into the widget.
  ///
  /// If [image] is not null, it returns a [_MemoryImageViewer] widget with the provided image data.
  /// If [imageFile] is not null, it returns a [_FileImageViewer] widget with the provided image file.
  /// If [imageUrl] is not null, it returns a [_NetworkImageViewer] widget with the provided image URL.
  /// If none of the above parameters are provided, it returns a [Center] widget with an [Icon] widget showing a red triangle exclamation icon.
  ///
  /// Returns a widget representing the image.
  Widget buildImageWidget({
    Uint8List? image,
    Uri? imageUrl,
    File? imageFile,
    String? assetsPath,
    String? blurHash,
    BoxFit fit = BoxFit.cover,
    BorderRadius borderRadius = BorderRadius.zero,
  }) {
    assert(
        image != null ||
            imageUrl != null ||
            imageFile != null ||
            assetsPath != null,
        'At least one of the image parameters must be provided.');
    assert(
      image != null &&
              imageUrl == null &&
              imageFile == null &&
              assetsPath == null ||
          image == null &&
              imageUrl != null &&
              imageFile == null &&
              assetsPath == null ||
          image == null &&
              imageUrl == null &&
              imageFile != null &&
              assetsPath == null ||
          image == null &&
              imageUrl == null &&
              imageFile == null &&
              assetsPath != null,
      'Only one of the image parameters can be provided.',
    );
    if (image != null) {
      return _MemoryImageViewer(
        image: image,
        fit: fit,
        borderRadius: borderRadius,
      );
    } else if (imageFile != null) {
      return _FileImageViewer(
        imageFile: imageFile,
        fit: fit,
        borderRadius: borderRadius,
      );
    } else if (imageUrl != null) {
      return _NetworkImageViewer(
        imageUri: imageUrl,
        fit: fit,
        borderRadius: borderRadius,
      );
    } else if (assetsPath != null) {
      return _AssetsImageViewer(
        imagePath: assetsPath,
        fit: fit,
        borderRadius: borderRadius,
      );
    } else {
      return const Center(
        child: Icon(
          Icons.warning,
          size: 32,
          color: Colors.red,
        ),
      );
    }
  }
}

/// A widget that displays an image from a network URL with optional blur hash placeholder and error handling.
///
/// The [_NetworkImageViewer] widget is used to display an image from a network URL. It uses the [OctoImage] widget
/// from the `cached_network_image` package to load and cache the image. It also supports displaying a blur hash
/// placeholder while the image is loading, and showing an error icon if the image fails to load.
///
/// Example usage:
/// ```dart
/// _NetworkImageViewer(
///   imageUri: Uri.parse('https://example.com/image.jpg'),
///   blurHash: 'L5H2EC=PM+yV0g-mq.wG9c010J}I',
///   fit: BoxFit.cover,
/// )
/// ```
class _NetworkImageViewer extends StatelessWidget {
  const _NetworkImageViewer({
    required this.imageUri,
    this.fit = BoxFit.cover,
    this.borderRadius = BorderRadius.zero,
  });

  final Uri imageUri;
  final BoxFit fit;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        if (imageUri.toString().isEmpty) {
          return Container(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
              borderRadius: borderRadius,
            ),
            child: Center(
              child: Icon(
                Icons.warning,
                size: 32,
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          );
        }
        return OctoImage(
          image: CachedNetworkImageProvider(imageUri.toString()),
          fit: fit,
          imageBuilder: (context, imageProvider) {
            return GestureDetector(
              onTap: () async {
                await showGeneralDialog<void>(
                  context: context,
                  barrierDismissible: true,
                  barrierLabel: 'Close',
                  barrierColor: Colors.black.withOpacity(0.6),
                  pageBuilder: (context, animation, secondaryAnimation) {
                    return Center(
                      child: AspectRatio(
                        aspectRatio: 0.8,
                        child: PhotoView(
                          imageProvider:
                              CachedNetworkImageProvider(imageUri.toString()),
                          backgroundDecoration: const BoxDecoration(
                            color: Colors.transparent,
                          ),
                        ),
                      ),
                    );
                  },
                  transitionBuilder:
                      (context, animation, secondaryAnimation, child) {
                    return BackdropFilter(
                      filter: ImageFilter.blur(
                          sigmaX: 20 * animation.value,
                          sigmaY: 20 * animation.value),
                      child: FadeTransition(
                        opacity: animation,
                        child: child,
                      ),
                    );
                  },
                );
              },
              child: Builder(
                builder: (context) {
                  if (borderRadius != BorderRadius.zero) {
                    return ClipRRect(
                      borderRadius: borderRadius,
                      child: imageProvider,
                    );
                  }
                  return imageProvider;
                },
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
                borderRadius: borderRadius,
              ),
              child: Center(
                child: Icon(
                  Icons.warning,
                  size: 32,
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
            );
          },
        );
      },
    );
  }
}

/// A widget that displays an image from memory with optional blur hash and fit options.
///
/// The [_MemoryImageViewer] widget takes in an [image] as a [Uint8List] and displays it using the [OctoImage] widget.
/// The [fit] parameter determines how the image should be fitted within its parent widget.
///
/// When the image is tapped, it opens a full-screen image viewer using the [PhotoView] function.
/// The image is wrapped in a [GestureDetector] to enable the tap gesture.
///
/// If an error occurs while loading the image, an error icon is displayed using the `errorBuilder` callback.
/// If the image is still loading, a circular progress indicator is displayed using the `placeholderBuilder` callback.
class _MemoryImageViewer extends StatelessWidget {
  const _MemoryImageViewer({
    required this.image,
    this.fit = BoxFit.cover,
    this.borderRadius = BorderRadius.zero,
  });

  final Uint8List image;
  final BoxFit fit;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    return OctoImage(
      image: MemoryImage(image),
      fit: fit,
      imageBuilder: (context, imageProvider) {
        return GestureDetector(
          onTap: () async {
            await showGeneralDialog<void>(
              context: context,
              barrierDismissible: true,
              barrierLabel: 'Close',
              barrierColor: Colors.black.withOpacity(0.6),
              pageBuilder: (context, animation, secondaryAnimation) {
                return Center(
                  child: AspectRatio(
                    aspectRatio: 0.8,
                    child: PhotoView(
                      imageProvider: MemoryImage(image),
                      backgroundDecoration: const BoxDecoration(
                        color: Colors.transparent,
                      ),
                    ),
                  ),
                );
              },
              transitionBuilder:
                  (context, animation, secondaryAnimation, child) {
                return BackdropFilter(
                  filter: ImageFilter.blur(
                      sigmaX: 20 * animation.value,
                      sigmaY: 20 * animation.value),
                  child: FadeTransition(
                    opacity: animation,
                    child: child,
                  ),
                );
              },
            );
          },
          child: Builder(
            builder: (context) {
              if (borderRadius != BorderRadius.zero) {
                return ClipRRect(
                  borderRadius: borderRadius,
                  child: imageProvider,
                );
              }
              return imageProvider;
            },
          ),
        );
      },
      placeholderBuilder: OctoPlaceholder.circularProgressIndicator(),
      errorBuilder: (context, error, stackTrace) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
            borderRadius: borderRadius,
          ),
          child: Center(
            child: Icon(
              Icons.warning,
              size: 32,
              color: Theme.of(context).colorScheme.error,
            ),
          ),
        );
      },
    );
  }
}

/// A widget that displays an image from a file with optional blur hash and fit options.
///
/// The [_FileImageViewer] widget takes in a [File] object representing the image file and a [fit] option
/// to control how the image is fitted within its container.
///
/// When the image is tapped, it opens a full-screen image viewer using the [PhotoView]
/// function, passing the [BuildContext] and the [FileImage] as parameters.
///
/// If an error occurs while loading the image, an error icon is displayed.
class _FileImageViewer extends StatelessWidget {
  const _FileImageViewer({
    required this.imageFile,
    this.fit = BoxFit.cover,
    this.borderRadius = BorderRadius.zero,
  });

  final File imageFile;
  final BoxFit fit;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    return OctoImage(
      image: FileImage(imageFile),
      fit: fit,
      imageBuilder: (context, imageProvider) {
        return GestureDetector(
          onTap: () async {
            await showGeneralDialog<void>(
              context: context,
              barrierDismissible: true,
              barrierLabel: 'Close',
              barrierColor: Colors.white.withOpacity(0.6),
              pageBuilder: (context, animation, secondaryAnimation) {
                return Center(
                  child: AspectRatio(
                    aspectRatio: 0.8,
                    child: PhotoView(
                      imageProvider: FileImage(imageFile),
                      backgroundDecoration: const BoxDecoration(
                        color: Colors.transparent,
                      ),
                    ),
                  ),
                );
              },
              transitionBuilder:
                  (context, animation, secondaryAnimation, child) {
                return BackdropFilter(
                  filter: ImageFilter.blur(
                      sigmaX: 20 * animation.value,
                      sigmaY: 20 * animation.value),
                  child: FadeTransition(
                    opacity: animation,
                    child: child,
                  ),
                );
              },
            );
          },
          child: Builder(
            builder: (context) {
              if (borderRadius != BorderRadius.zero) {
                return ClipRRect(
                  borderRadius: borderRadius,
                  child: imageProvider,
                );
              }
              return imageProvider;
            },
          ),
        );
      },
      placeholderBuilder: OctoPlaceholder.circularProgressIndicator(),
      errorBuilder: (context, error, stackTrace) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
            borderRadius: borderRadius,
          ),
          child: Center(
            child: Icon(
              Icons.warning,
              size: 32,
              color: Theme.of(context).colorScheme.error,
            ),
          ),
        );
      },
    );
  }
}

/// A widget that displays an image from a assets with optional blur hash and fit options.
///
/// The [_AssetsImageViewer] widget takes in a [String] path representing the image file from assets and a [fit] option
/// to control how the image is fitted within its container.
///
/// If an error occurs while loading the image, an error icon is displayed.
class _AssetsImageViewer extends StatelessWidget {
  const _AssetsImageViewer({
    required this.imagePath,
    this.fit = BoxFit.cover,
    this.borderRadius = BorderRadius.zero,
  });

  final String imagePath;
  final BoxFit fit;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    return OctoImage(
      image: AssetImage(imagePath),
      fit: fit,
      imageBuilder: (context, imageProvider) {
        return Builder(
          builder: (context) {
            if (borderRadius != BorderRadius.zero) {
              return ClipRRect(
                borderRadius: borderRadius,
                child: imageProvider,
              );
            }
            return imageProvider;
          },
        );
      },
      placeholderBuilder: OctoPlaceholder.circularProgressIndicator(),
      errorBuilder: (context, error, stackTrace) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
            borderRadius: borderRadius,
          ),
          child: Center(
            child: Icon(
              Icons.warning,
              size: 32,
              color: Theme.of(context).colorScheme.error,
            ),
          ),
        );
      },
    );
  }
}
