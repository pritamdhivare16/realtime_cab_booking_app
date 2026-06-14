class ValidationService {
  static bool isNumeric(String? string) {
    // Null or empty string is not a number
    if (string == null || string.isEmpty) {
      return false;
    }

    // Try to parse input string to number.
    // Both integer and double work.
    // Use int.tryParse if you want to check integer only.
    // Use double.tryParse if you want to check double only.
    final number = num.tryParse(string);

    if (number == null) {
      return false;
    }

    return true;
  }

  static String? validateEmail(String? value) {
    final RegExp emailRegExp = RegExp(
      r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+',
    );
    if (value!.isEmpty) {
      return 'Email is required';
    } else if ((emailRegExp.hasMatch(value) &&
            !value.contains('.com.com') &&
            !value.contains('.in.com') &&
            !value.contains('.com.in')) ==
        false) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }

    // Check if the value is numeric
    if (!isNumeric(value)) {
      return 'Please enter a valid phone number';
    }

    // Check if the length is less than 10 digits
    if (value.length < 10) {
      return 'Phone number must be at least 10 digits';
    }

    // If all validations pass
    return null;
  }

  static String? validatePass(String? value) {
    if (value!.isEmpty) {
      return 'Please enter a password';
    }

    return null;
  }

  static String? validateRePass(String? value1, String? value2) {
    if (value1!.isEmpty) {
      return 'Please enter a confirm password';
    } else if (value2 != value1) {
      return 'Password and confirm password should be same';
    }

    return null;
  }

  static String? validateNumber(String? value) {
    if (value!.isEmpty) {
      return 'Please Enter Mobile Number';
    }

    if (value.length < 10) {
      return 'Please Enter Valid Mobile Number';
    }
    return null;
  }

  static String? validateDropDown(Object? value, String? message) {
    if (value == null) {
      return "  $message";
    }
    return null;
  }

  static String? validateString(String? value, String? message) {
    if (value!.isEmpty) {
      return '$message';
    }
    return null;
  }
}

String? validatePassword(String? params) {
  if (params != null && params.isNotEmpty) {
    return null;
  } else {
    return 'Please Enter Password!';
  }
}

String? validatePhoneNumber(
  String? params, {
  String? noInputError,
  String? validError,
}) {
  if (params != null && params.isNotEmpty) {
    var regex = RegExp(r'^\d{10}$');
    if (regex.hasMatch(params)) {
      return null;
    } else {
      return validError ?? 'Please Enter Valid Phone Number!';
    }
  } else {
    return noInputError ?? 'Please Enter Phone Number!';
  }
}

String? aadharValidation(String? value) {
  final aadhar = value?.trim() ?? '';
  final cleanAadhar = aadhar.replaceAll(' ', '');

  if (cleanAadhar.isEmpty) {
    return 'Aadhaar number is required';
  } else if (!RegExp(r'^[0-9]+$').hasMatch(cleanAadhar)) {
    return 'Aadhaar must contain only digits';
  } else if (cleanAadhar.length != 12) {
    return 'Aadhaar must be exactly 12 digits';
  }

  return null;
}

String? validatePhoneNumberWithlength(
  String? params, {
  String? noInputError,
  String? validError,
  int expectedLength = 10,
}) {
  if (params != null && params.isNotEmpty) {
    var regex = RegExp(r'^\d+$'); // Checks only digits
    if (regex.hasMatch(params) && params.length == expectedLength) {
      return null;
    } else {
      return validError ??
          'Phone number must be exactly $expectedLength digits.';
    }
  } else {
    return noInputError ?? 'Please Enter Phone Number!';
  }
}

String? validatePhoneNumber1(
  String? params, {
  String? noInputError,
  String? validError,
}) {
  if (params != null && params.isNotEmpty) {
    var regex = RegExp(r'^\d{10}$');
    if (regex.hasMatch(params)) {
      return null;
    } else {
      return validError ?? 'Please Enter Valid Alternate Number Number!';
    }
  } else {
    return noInputError ?? 'Please Enter Phone Number!';
  }
}

String? aadharNumber(String? params, {String? validError}) {
  var regex = RegExp(r'^\d{12}$'); // Regex to match exactly 12 digits
  if (regex.hasMatch(params ?? '')) {
    return null;
  } else {
    return validError ?? 'Please Enter a Valid Aadhaar Number!';
  }
}

String? panNumber(String? params, {String? errorMsg}) {
  if (params != null && params.isNotEmpty) {
    return null;
  } else {
    return errorMsg ?? 'Please Enter Input!';
  }
}

String? validateName(
  String? params, {
  String? noInputError,
  String? validError,
}) {
  if (params != null && params.isNotEmpty) {
    var regex = RegExp(r'^[\u0900-\u0965a-zA-Z\s]+$');
    if (regex.hasMatch(params)) {
      return null;
    } else {
      return validError ?? 'Please Enter Valid Input!';
    }
  } else {
    return noInputError ?? 'Please Enter Input!';
  }
}

String? validateAddress(String? params) {
  if (params != null && params.isNotEmpty) {
    var regex = RegExp(r'^[a-zA-Z0-9\s\-\.,#]+$');
    if (regex.hasMatch(params)) {
      return null;
    } else {
      return 'Please Enter Valid Input!';
    }
  } else {
    return 'Please Enter Input!';
  }
}

String? validateNumber(String? params, {String? error2, String? error1}) {
  if (params != null && params.isNotEmpty) {
    var regex = RegExp(r'^\d+$');
    if (regex.hasMatch(params)) {
      return null;
    } else {
      return error1 ?? 'Please Enter Valid Number!';
    }
  } else {
    return error2 ?? 'Please Enter Valid Input!';
  }
}

String? validateFloatNumber(String? params, {String? error2, String? error1}) {
  if (params != null && params.isNotEmpty) {
    var regex = RegExp(r'^\d+(\.\d+)?$');
    if (regex.hasMatch(params)) {
      return null;
    } else {
      return error1 ?? 'Please Enter a Valid Number!';
    }
  } else {
    return error2 ?? 'Please Enter Valid Input!';
  }
}

String? validateAmount(String? params, {String? error2, String? error1}) {
  if (params == null || params.isEmpty) {
    return error2 ?? 'Please Enter Valid Input!';
  } else if (double.tryParse(params) == null || double.parse(params) <= 0) {
    return error1 ?? 'Amount should be greater than zero and a valid amount!';
  } else {
    return null;
  }
}

String? validateNumberGTO(String? params, {String? error2, String? error1}) {
  if (params != null && params.isNotEmpty) {
    var regex = RegExp(r'^\d+$');
    if (regex.hasMatch(params)) {
      if (int.parse(params) > 0) {
        return null;
      } else {
        return error1 ?? 'Please Enter Valid Number!';
      }
    } else {
      return error1 ?? 'Please Enter Valid Number!';
    }
  } else {
    return error2 ?? 'Please Enter Valid Input!';
  }
}

String? validateEmail(String? params) {
  if (params != null && params.isNotEmpty) {
    // Enhanced regex to avoid consecutive dots and validate the domain
    var regex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (regex.hasMatch(params) &&
        !params.contains('..') && // Disallow consecutive dots
        params.split('@').last.split('.').length >= 2) {
      return null;
    } else {
      return 'Please Enter a Valid Email!';
    }
  } else {
    return 'Please Enter Email!';
  }
}

String? validateAnyInput(String? params, {String? errorMsg}) {
  if (params != null && params.isNotEmpty) {
    return null;
  } else {
    return errorMsg ?? 'Please Enter Input!';
  }
}

String? validateAnyInputTwo(String? params, {String? errorMsg}) {
  if (params == null || params.isEmpty) {
    return errorMsg ?? 'Please Enter Input!';
  }

  // Regex to allow only letters, numbers, and spaces (no special characters)
  final regex = RegExp(r'^[a-zA-Z0-9\s]+$');

  if (!regex.hasMatch(params)) {
    return 'Special characters are not allowed!';
  }

  return null; // Valid input
}

String? validateSelectedOptions(String? params, {String? error}) {
  if (params != null && params.isNotEmpty) {
    return null;
  } else {
    return error ?? 'Please Select Date!';
  }
}

String? validatePanNumber(String? pan) {
  if (pan != null && pan.isNotEmpty) {
    // Regex for validating Indian PAN numbers
    var regex = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$');
    if (regex.hasMatch(pan)) {
      return null;
    } else {
      return 'Please enter a valid PAN number!';
    }
  } else {
    return 'Please enter PAN number!';
  }
}

String? validateSelectedDatesOptions(String? date1, String? date2) {
  if (date1 != null && date1.isNotEmpty && date2 != null && date2.isNotEmpty) {
    return null;
  } else {
    return 'Please Select Date Range!';
  }
}

String? validateIfscCode(String? value) {
  // Check if field is empty
  if (value == null || value.isEmpty) {
    return 'IFSC Code is Mandatory';
  }

  // IFSC code must be exactly 11 characters
  if (value.length != 11) {
    return 'IFSC code must be exactly 11 characters';
  }

  // IFSC pattern: 4 alphabets + '0' + 6 alphanumeric characters
  String pattern = r'^[A-Z]{4}0[A-Z0-9]{6}$';
  RegExp regExp = RegExp(pattern);

  if (!regExp.hasMatch(value)) {
    return 'Invalid IFSC code format';
  }

  return null;
}

String? validateBankAccountNumber(String? value) {
  if (value == null || value.isEmpty) {
    return 'Bank Account Number is Mandatory';
  }

  if (value.length < 9 || value.length > 18) {
    return 'Bank account number must be between 9 and 18 digits';
  }

  String pattern = r'^[0-9]+$';
  RegExp regExp = RegExp(pattern);

  if (!regExp.hasMatch(value)) {
    return 'Bank account number must contain only digits';
  }

  return null;
}
