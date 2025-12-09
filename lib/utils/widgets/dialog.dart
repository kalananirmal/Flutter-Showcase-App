import 'package:flutter/material.dart';

// Future<void> appAdaptiveDialog({
//   required BuildContext context,
//   String? title,
//   String? content,
//   String confirmText = 'OK',
//   String? cancelText,
//   VoidCallback? onConfirm,
//   VoidCallback? onCancel,
// }) async {
//   if (Theme.of(context).platform == TargetPlatform.iOS) {
//     return showCupertinoDialog<void>(
//       context: context,
//       builder: (BuildContext context) {
//         return CupertinoAlertDialog(
//           title: title != null ? Text(title) : null,
//           content: content != null ? Text(content) : null,
//           actions: <Widget>[
//             if (cancelText != null)
//               CupertinoDialogAction(
//                 onPressed: () {
//                   Navigator.of(context).pop();
//                   if (onCancel != null) onCancel();
//                 },
//                 child: Text(
//                   cancelText,
//                   style: const TextStyle(color: Colors.blue),
//                 ),
//               ),
//             CupertinoDialogAction(
//               onPressed: () {
//                 Navigator.of(context).pop();
//                 if (onConfirm != null) onConfirm();
//               },
//               child: Text(
//                 confirmText,
//                 style: const TextStyle(color: Colors.blue),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   } else {
//     return showDialog<void>(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: title != null ? Text(title) : null,
//           content: content != null ? Text(content) : null,
//           actions: <Widget>[
//             if (cancelText != null)
//               TextButton(
//                 onPressed: () {
//                   Navigator.of(context).pop();
//                   if (onCancel != null) onCancel();
//                 },
//                 child: Text(cancelText),
//               ),
//             TextButton(
//               onPressed: () {
//                 Navigator.of(context).pop();
//                 if (onConfirm != null) onConfirm();
//               },
//               child: Text(confirmText),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }

Future<void> appAdaptiveDialog({
  required BuildContext context,
  required String title,
  required String content,
  String confirmText = 'OK',
  VoidCallback? onConfirm,
  String? cancelText,
  VoidCallback? onCancel,
}) async {
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog.adaptive(
        title: Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
        ),
        content: Text(content),
        actions: <Widget>[
          if (cancelText != null)
            TextButton(
              style: TextButton.styleFrom(
                alignment: Alignment.center,
                foregroundColor: Colors.blue,
              ),
              onPressed: () {
                Navigator.of(context).pop();
                if (onCancel != null) onCancel();
              },
              child: Text(
                cancelText,
                style: const TextStyle(
                  fontSize: 16,
                ),
              ),
            ),
          TextButton(
            style: TextButton.styleFrom(
              alignment: Alignment.center,
              foregroundColor: Colors.blue,
            ),
            onPressed: () {
              Navigator.of(context).pop();
              if (onConfirm != null) onConfirm();
            },
            child: Text(
              confirmText,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
          ),
        ],
      );
    },
  );
}
