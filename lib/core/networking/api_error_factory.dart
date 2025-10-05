import 'package:flutter/material.dart';
import 'package:shoppe/core/networking/api_error_model.dart';
import 'package:shoppe/core/networking/local_status_codes.dart';

// ignore: depend_on_referenced_packages

class ApiErrorFactory {
  static ApiErrorModel get defaultError => ApiErrorModel(
    message: "Something went wrong",
    icon: Icons.error,
    statusCode: LocalStatusCodes.defaultError,
    errors: ["Error Occured!"],
  );
}
