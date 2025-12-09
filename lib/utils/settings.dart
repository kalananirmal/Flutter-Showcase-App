// ignore_for_file: lines_longer_than_80_chars

import 'dart:developer';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

/// This file contains the [AppSettings] class, which represents the application settings.
/// It provides methods and properties to access various settings based on the current environment.
/// The [AppSettings] class also includes methods to retrieve device information such as device ID and device name.
/// The [AppEnvironment] enum defines the possible environments: development, production, and staging.
/// The [AppSettingValue] class is a generic class that represents a setting value with different values for each environment.
///
/// Example usage:
///
/// ```dart
/// final settings = AppSettings(AppEnvironment.development);
///
/// print(settings.isDevelopment);
/// print(settings.baseUrl);
/// print(await settings.getDeviceId());
/// ```
class AppSettings {
  AppSettings(this._environment);

  final AppEnvironment _environment;
  final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
  final Uuid uuid = const Uuid();

  bool get isDevelopment => _environment == AppEnvironment.development;
  bool get isProduction => _environment == AppEnvironment.production;
  bool get isStaging => _environment == AppEnvironment.staging;

  final _hostUrl = const AppSettingValue<String>(
    developmentValue: '',
    productionValue: '',
    stagingValue: '',
  );

  final _baseUrl = const AppSettingValue<String>(
    developmentValue:
        '',
    productionValue: '',
    stagingValue: '',
  );

  final _apiKey = const AppSettingValue<String>(
    developmentValue: '',
    productionValue: '',
    stagingValue: '',
  );

  final _sessionSecretKey = const AppSettingValue<String>(
    developmentValue: 'E361EB61F2154',
    productionValue: '628EC734E5587',
    stagingValue: '2C38B85591396',
  );

  final _mapApiKey = const AppSettingValue<String>(
    developmentValue: '',
    productionValue: '',
    stagingValue: '',
  );
  String get host {
    switch (_environment) {
      case AppEnvironment.development:
        return _hostUrl.developmentValue;
      case AppEnvironment.production:
        return _hostUrl.productionValue ?? _hostUrl.developmentValue;
      case AppEnvironment.staging:
        return _hostUrl.stagingValue ?? _hostUrl.developmentValue;
    }
  }

  String get baseUrl {
    switch (_environment) {
      case AppEnvironment.development:
        return _baseUrl.developmentValue;
      case AppEnvironment.production:
        return _baseUrl.productionValue ?? _baseUrl.developmentValue;
      case AppEnvironment.staging:
        return _baseUrl.stagingValue ?? _baseUrl.developmentValue;
    }
  }

  String get apiKey {
    switch (_environment) {
      case AppEnvironment.development:
        return _apiKey.developmentValue;
      case AppEnvironment.production:
        return _apiKey.productionValue ?? _apiKey.developmentValue;
      case AppEnvironment.staging:
        return _apiKey.stagingValue ?? _apiKey.developmentValue;
    }
  }

  String get sessionSecretKey {
    switch (_environment) {
      case AppEnvironment.development:
        return _sessionSecretKey.developmentValue;
      case AppEnvironment.production:
        return _sessionSecretKey.productionValue ??
            _sessionSecretKey.developmentValue;
      case AppEnvironment.staging:
        return _sessionSecretKey.stagingValue ??
            _sessionSecretKey.developmentValue;
    }
  }

  String get mapApiKey {
    switch (_environment) {
      case AppEnvironment.development:
        return _mapApiKey.developmentValue;
      case AppEnvironment.production:
        return _mapApiKey.productionValue ?? _mapApiKey.developmentValue;
      case AppEnvironment.staging:
        return _mapApiKey.stagingValue ?? _mapApiKey.developmentValue;
    }
  }

  /// Returns the device platform as a string.
  /// If the platform is Android, it returns 'ANDROID'.
  /// If the platform is iOS, it returns 'IOS'.
  /// If the platform is unknown or an error occurs, it returns 'UNKNOWN'.
  String getDevicePlatform() {
    try {
      if (defaultTargetPlatform == TargetPlatform.android) {
        return 'ANDROID';
      } else if (defaultTargetPlatform == TargetPlatform.iOS) {
        return 'IOS';
      } else {
        return 'UNKNOWN';
      }
    } catch (e) {
      log('Error getting device Platform: $e');
      return 'UNKNOWN';
    }
  }

  /// Retrieves the device ID asynchronously.
  ///
  /// This method checks the default target platform and retrieves the device ID accordingly.
  /// If the default target platform is Android, it uses the `deviceInfoPlugin` to get the Android device ID.
  /// If the default target platform is iOS, it uses the `DeviceInfoPlugin` to get the iOS device ID.
  /// If the default target platform is neither Android nor iOS, it returns a default device ID of 'UNKNOWN'.
  ///
  /// If an error occurs while retrieving the device ID, it logs the error and returns a default device ID of 'UNKNOWN'.
  ///
  /// Returns the device ID as a `String`.
  Future<String> getDeviceId() async {
    try {
      if (defaultTargetPlatform == TargetPlatform.android) {
        final androidInfo = await deviceInfoPlugin.androidInfo;
        return uuid.v5(Uuid.NAMESPACE_DNS, androidInfo.id);
      } else if (defaultTargetPlatform == TargetPlatform.iOS) {
        final iosInfo = await DeviceInfoPlugin().iosInfo;
        return uuid.v5(Uuid.NAMESPACE_DNS, iosInfo.identifierForVendor);
      } else {
        return uuid.v5(Uuid.NAMESPACE_DNS, 'UNKNOWN');
      }
    } catch (e) {
      log('Error getting device ID: $e');
      return uuid.v5(Uuid.NAMESPACE_DNS, 'UNKNOWN');
    }
  }
}

/// Enum representing different environments for the application.
///
/// The [AppEnvironment] enum defines three different environments:
/// - development: Used for local development and testing.
/// - production: Used for the live production environment.
/// - staging: Used for staging or pre-production environment.
enum AppEnvironment {
  development,
  production,
  staging,
}

/// A generic class representing the value of an application setting.
///
/// The [AppSettingValue] class is used to define the default value of a setting,
/// as well as optional values for different environments such as development,
/// production, and staging. The type parameter [T] represents the type of the value.
class AppSettingValue<T> {
  const AppSettingValue({
    required this.developmentValue,
    this.productionValue,
    this.stagingValue,
  });

  final T developmentValue;
  final T? productionValue;
  final T? stagingValue;
}
