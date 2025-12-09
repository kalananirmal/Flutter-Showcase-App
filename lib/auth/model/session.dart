// ignore_for_file: lines_longer_than_80_chars
import 'package:flutter_showcase/utils/utils.dart';

/// This class represents a user session. It contains the user ID, access token, and the creation date of the session.
///
/// **Note:** This class is not generated from a JSON object. So don't replace it with a generated class.
///
/// Every time when new values are added to the class, the [Session.fromJson], [toJson] and [syncPreserveAccessToken] methods should be updated accordingly.
class Session {
  Session({
    required this.userId,
    required this.accessToken,
    this.isEmailVerified = false,
    this.isProfileCompleted = false,
  });

  /// Creates a [Session] object from a JSON map.
  ///
  /// **Note:** Since [Session.fromJson] will called from various places in the application,
  /// with different JSON maps, it is important to handle the edge cases properly.
  ///
  /// The [json] parameter is a map containing the session data.
  /// If the map does not contain a 'created_at' key or the value is null,
  /// the current date and time will be used as the default value.
  /// If the map contains an 'email_verified_at' key and the value is not null,
  /// the 'verified_status' property will be set to true.
  /// If the map does not contain an 'profile_status key, the default value will be false.
  ///
  /// Returns a [Session] object with the parsed data.
  factory Session.fromJson(Map<String, dynamic> json) {
    return Session(
      // The user ID is parsed as a string. If the value is null, it is set to '0'. This is to prevent any issues with the user ID.
      // Value assumed to be never null.
      userId: tryParseString(json['uuid']),
      accessToken: tryParseString(json['access_token']),
      isEmailVerified: tryParseBool(json['verified_status']),
      isProfileCompleted: tryParseBool(json['profile']),
    );
  }

  String userId;
  String accessToken;
  bool isEmailVerified = false;
  bool isProfileCompleted = false;

  Map<String, dynamic> toJson() {
    return {
      'uuid': userId,
      'access_token': accessToken,
      'verified_status': isEmailVerified ? 1 : 0,
      'profile': isProfileCompleted ? 1 : 0
    };
  }

  @override
  String toString() {
    return 'Session(userId: $userId, accessToken: $accessToken, isEmailVerified: $isEmailVerified, isProfileCompleted: $isProfileCompleted,)';
  }

  /// Syncs and preserves the access token of a session.
  ///
  /// This method takes a [Session] object as input and returns a new [Session] object with the same properties, except for the access token.
  /// The access token of the input session is replaced with the current access token.
  ///
  /// Parameters:
  /// - [session]: The session object to sync and preserve the access token.
  ///
  /// Returns:
  /// A new [Session] object with the same properties as the input session, except for the access token.
  Session syncPreserveAccessToken(Session session) {
    return Session(
      userId: session.userId,
      accessToken: accessToken,
      isEmailVerified: session.isEmailVerified,
      isProfileCompleted: session.isProfileCompleted,
    );
  }
}
