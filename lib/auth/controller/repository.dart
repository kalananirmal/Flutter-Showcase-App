// ignore_for_file: flutter_style_todos, lines_longer_than_80_chars

import 'package:flutter_showcase/auth/auth.dart';

import 'package:flutter_showcase/utils/utils.dart';

/// This class represents a repository for authentication-related operations.
/// It extends the [ApiClient] class.
class AuthRepository extends ApiClient {
  AuthRepository() : super();

  /// Registers a new user with the provided [request] data.
  /// Returns a [Future] that completes with a [Session] object if the registration is successful.
  /// Throws an [Exception] if the registration fails.

  // Register API (POST API - /register)
  Future<Session> register(RegisterRequestModel request) async {
    try {
      // TODO: Remove the following section after implementing the API call. Use the `post` method to make the API call.

      final tempPayload = {
        'result': true,
        'message': 'User registered successfully',
        'payload': {
          'id': '1',
          'access_token': 'token',
          'created_at': DateTime.now().toIso8601String(),
          'verified_status': false,
          'profile': false,
        },
      };
      final response = Response<dynamic>(
          requestOptions: RequestOptions(path: '/register'), data: tempPayload);
      final apiResponse =
          ApiResponse.fromJson(response.data as Map<String, dynamic>);
      if (apiResponse is ApiFailureResponse) {
        throw Exception(apiResponse.message);
      } else {
        // /// Inject the user profile service and set the user profile.
        // /// This is a temporary solution until we have a proper user profile service.
        // GetIt.I<UserService>().userProfile =
        //     UserProfile.fromJson(apiResponse.data as Map<String, dynamic>);
        return Session.fromJson(apiResponse.data as Map<String, dynamic>);
      }
    } on Exception catch (e) {
      return onError(e);
    }
  }

  /// Verifies the user's email with the provided [code].
  /// Returns a [Future] that completes with a [Session] object if the verification is successful.
  /// Throws an [Exception] if the verification fails.
  Future<Session> verifyEmail(
      {required String code, required String token}) async {
    try {
      //TODO: Remove the following section after implementing the API call. Use the `post` method to make the API call.
      final tempPayload = {
        'result': true,
        'message': 'User registered successfully',
        'payload': {
          'id': '1',
          'access_token': 'token',
          'created_at': DateTime.now().toIso8601String(),
          'verified_status': true,
          'profile': false,
        },
      };
      final response = Response<dynamic>(
          requestOptions: RequestOptions(
              path: '/verify-email', headers: {'x-access-token': token}),
          data: tempPayload);
      final apiResponse =
          ApiResponse.fromJson(response.data as Map<String, dynamic>);
      if (apiResponse is ApiFailureResponse) {
        throw Exception(apiResponse.message);
      } else {
        return Session.fromJson(apiResponse.data as Map<String, dynamic>);
      }
    } on Exception catch (e) {
      return onError(e);
    }
  }

  /// Resend the verification code for email verification during registration.
  /// Returns a [Future] that completes with a [bool] value indicating whether the resend is successful.
  /// Throws an [Exception] if the resend fails.
  Future<bool> resendVerifyCode(
      {required String email, required String token}) async {
    try {
      final response = await post('/resend-otp-code',
          data: FormData.fromMap({'email': email}),
          options: Options(headers: {'x-access-token': token}));
      final apiResponse =
          ApiResponse.fromJson(response.data as Map<String, dynamic>);
      if (apiResponse is ApiFailureResponse) {
        throw Exception(apiResponse.message);
      } else {
        return true;
      }
    } on Exception catch (e) {
      return onError(e);
    }
  }

  /// Logs in a user with the provided [request] data.
  /// Returns a [Future] that completes with a [Session] object if the login is successful.
  /// Throws an [Exception] if the login fails.
  Future<Session> login(SignInRequestModel request) async {
    try {
      final tempPayload = {
        'result': true,
        'message': 'User registered successfully',
        'payload': {
          'id': '1',
          'access_token': 'token',
          'created_at': DateTime.now().toIso8601String(),
          'verified_status': true,
          'profile': true,
        },
      };
      final response = Response<dynamic>(
          requestOptions: RequestOptions(path: '/login'), data: tempPayload);
      final apiResponse =
          ApiResponse.fromJson(response.data as Map<String, dynamic>);
      if (apiResponse is ApiFailureResponse) {
        throw Exception(apiResponse.message);
      } else {
        // /// Inject the user profile service and set the user profile.
        // /// This is a temporary solution until we have a proper user profile service.
        // GetIt.I<UserService>().userProfile =
        //     UserProfile.fromJson(apiResponse.data as Map<String, dynamic>);
        return Session.fromJson(apiResponse.data as Map<String, dynamic>);
      }
    } on Exception catch (e) {
      return onError(e);
    }
  }

  /// Sends a request to reset the password for the given email.
  ///
  /// Returns a [Future] that completes with a [bool] value indicating whether the request was successful or not.
  /// Throws an [Exception] if the API response is a failure.
  Future<bool> forgotPasswordEmail({required String email}) async {
    try {
      final response = await post('/password/email',
          data: FormData.fromMap({'email': email}));
      final apiResponse =
          ApiResponse.fromJson(response.data as Map<String, dynamic>);
      if (apiResponse is ApiFailureResponse) {
        throw Exception(apiResponse.message);
      } else {
        return true;
      }
    } on Exception catch (e) {
      return onError(e);
    }
  }

  /// Logs out the current user.
  /// Returns a [Future] that completes with a [bool] value indicating whether the logout is successful.
  /// Throws an [Exception] if the logout fails.
  Future<bool> logOut({required String token}) async {
    try {
      final tempPayload = {
        'result': true,
        'message': 'User logged out successfully',
      };
      final response = Response<dynamic>(
          requestOptions: RequestOptions(path: '/logout'), data: tempPayload);
      final apiResponse =
          ApiResponse.fromJson(response.data as Map<String, dynamic>);
      if (apiResponse is ApiFailureResponse) {
        throw Exception(apiResponse.message);
      } else {
        return true;
      }
    } on Exception catch (e) {
      return onError(e);
    }
  }

  /// Retrieves the current user as a [Session] object.
  ///
  /// This method makes an API call to retrieve the details of the current user
  /// using the provided [token]. It returns a [Session] object representing
  /// the current user's session.
  ///
  /// Throws an [Exception] if the API response is a failure, with the
  /// corresponding error message.
  ///
  /// Throws an [Exception] if an error occurs during the API call.
  Future<Session> getCurrentUserAsSession({required String token}) async {
    try {
      // TODO: Remove the following section after implementing the API call. Use the `post` method to make the API call.
      // return Session if successful, throw Exception if failed

      final tempPayload = {
        'result': true,
        'message': 'User registered successfully',
        'payload': {
          'id': '1',
          'access_token': 'token',
          'created_at': DateTime.now().toIso8601String(),
          'verified_status': true,
          'profile': true,
        },
      };
      final response = Response<dynamic>(
          requestOptions: RequestOptions(
              path: '/profile', headers: {'x-access-token': token}),
          data: tempPayload);
      // real API call goes here
      final apiResponse =
          ApiResponse.fromJson(response.data as Map<String, dynamic>);
      if (apiResponse is ApiFailureResponse) {
        throw Exception(apiResponse.message);
      } else {
        return Session.fromJson(apiResponse.data as Map<String, dynamic>);
      }
    } on Exception catch (e) {
      return onError(e);
    }
  }
}
