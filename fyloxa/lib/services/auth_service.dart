import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {

  /// 🔥 CHANGE THIS IP
  ///
  /// Emulator:
  /// http://10.0.2.2:5000
  ///
  /// Real Device:
  /// http://192.168.1.5:5000
  ///
  static const String baseUrl =
      "http://172.21.226.36:5000/api/v1/a7x20261/fyloxa";

  /// =========================
  /// SEND OTP
  /// =========================
  static Future<Map<String, dynamic>> sendOtp(
    String phone,
  ) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/send-otp"),

        headers: {
          "Content-Type": "application/json",
        },

        body: jsonEncode({
          "phone": phone,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 ||
          response.statusCode == 201) {

        return {
          "success": true,
          "message": data["message"] ?? "OTP Sent Successfully",
        };
      }

      return {
        "success": false,
        "message": data["message"] ?? "Failed to send OTP",
      };

    } catch (e) {

      return {
        "success": false,
        "message": "Server Error: $e",
      };
    }
  }

  /// =========================
  /// VERIFY OTP
  /// =========================
  static Future<Map<String, dynamic>> verifyOtp(
    String phone,
    String otp,
  ) async {

    try {

      final response = await http.post(
        Uri.parse("$baseUrl/verify-otp"),

        headers: {
          "Content-Type": "application/json",
        },

        body: jsonEncode({
          "phone": phone,
          "otp": otp,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 ||
          response.statusCode == 201) {

        return {
          "success": true,
          "message": data["message"] ?? "OTP Verified",

          /// OPTIONAL TOKEN
          "token": data["token"],

          /// OPTIONAL USER
          "user": data["user"],
        };
      }

      return {
        "success": false,
        "message": data["message"] ?? "Invalid OTP",
      };

    } catch (e) {

      return {
        "success": false,
        "message": "Server Error: $e",
      };
    }
  }
}