import 'package:url_launcher/url_launcher.dart';

/// Configuration required before using [launchHyperLink] or [launchPhoneNumber]:
///
/// For iOS:
/// Add the following to your Info.plist file:
/// ```xml
/// <key>LSApplicationQueriesSchemes</key>
/// <array>
///   <string>sms</string>
///   <string>tel</string>
/// </array>
/// ```
///
/// For Android (API level 30 and above):
/// Add the following to your AndroidManifest.xml file:
/// ```xml
/// <!-- Provide required visibility configuration for API level 30 and above -->
/// <queries>
///   <!-- If your app checks for SMS support -->
///   <intent>
///     <action android:name="android.intent.action.VIEW" />
///     <data android:scheme="sms" />
///   </intent>
///   <!-- If your app checks for call support -->
///   <intent>
///     <action android:name="android.intent.action.VIEW" />
///     <data android:scheme="tel" />
///   </intent>
///   <!-- If your application checks for inAppBrowserView launch mode support -->
///   <intent>
///     <action android:name="android.support.customtabs.action.CustomTabsService" />
///   </intent>
/// </queries>
/// ```

/// Launches a URL in an external application.
/// [hyperLink] is the URL to be launched.
///
/// This function checks if the given URL can be launched. If it can,
/// it launches the URL in an external application. If it can't, it
/// throws an error.
///
/// Example usage:
/// ```
/// launchHyperLink('https://example.com');
/// ```
launchHyperLink(String hyperLink) async {
  // Parse the hyperlink string to a Uri object
  final Uri url = Uri.parse(hyperLink);

  // Check if the URL can be launched
  if (await canLaunchUrl(url)) {
    // Launch the URL in an external application
    await launchUrl(url, mode: LaunchMode.externalApplication);
  } else {
    // Throw an error if the URL cannot be launched
    throw 'Could not launch $url';
  }
}

/// Launches a phone dialer with a given phone number.
/// [phoneNumber] is the phone number to be dialed.
///
/// This function checks if the phone number can be launched. If it can,
/// it launches the phone dialer with the phone number. If it can't, it
/// throws an error.
///
/// Example usage:
/// ```
/// launchPhoneNumber('1234567890');
/// ```
launchPhoneNumber(String phoneNumber) async {
  // Create a Uri object with the 'tel' scheme and the phone number
  final Uri phn = Uri(scheme: 'tel', path: phoneNumber);

  // Check if the phone number can be launched
  if (await canLaunchUrl(phn)) {
    // Launch the phone dialer with the phone number
    await launchUrl(phn);
  } else {
    // Throw an error if the phone number cannot be launched
    throw 'Could not launch $phn';
  }
}
