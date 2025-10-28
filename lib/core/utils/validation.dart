import 'package:flutter/cupertino.dart';

class Validators {
  static FormFieldValidator<String> emptyValidator() {
    return (value) {
      if (value == null || value.isEmpty || value.trim().isEmpty) {
        return "Empty Input";
      } else {
        return null;
      }
    };
  }
}
