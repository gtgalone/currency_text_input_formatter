library currency_text_input_formatter;

import 'dart:math';

import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

/// Flutter plugin for currency text input formatter.
///
/// See [the official documentation](https://github.com/gtgalone/currency_text_input_formatter)
/// for more information on how to use TextInputFormatter.
class CurrencyTextInputFormatter extends TextInputFormatter {
  /// Builds an CurrencyTextInputFormatter with the following parameters.
  ///
  /// [format] Number format .
  ///
  /// [enableNegative] argument is used to enable negative value.
  ///
  /// [inputDirection] argument is used to set input direction.
  ///
  /// [minValue] argument is used to set min value.
  ///
  /// [maxValue] argument is used to set max value.
  ///
  /// [onChange] argument is used to set callback when value is changed.
  ///
  /// [maintainCursorPosition] argument is used to keep the cursor in place
  /// when editing in the middle of the text.
  factory CurrencyTextInputFormatter(
    NumberFormat format, {
    bool enableNegative = true,
    InputDirection inputDirection = InputDirection.right,
    num? minValue,
    num? maxValue,
    Function(String)? onChange,
    bool maintainCursorPosition = false,
  }) {
    return CurrencyTextInputFormatter._(
      format,
      enableNegative,
      inputDirection,
      minValue,
      maxValue,
      onChange,
      maintainCursorPosition,
    );
  }

  CurrencyTextInputFormatter._(
    this.format,
    this.enableNegative,
    this.inputDirection,
    this.minValue,
    this.maxValue,
    this.onChange,
    this.maintainCursorPosition,
  );

  /// Builds an CurrencyTextInputFormatter with the following parameters.
  ///
  /// [locale] argument is used to locale of NumberFormat currency.
  ///
  /// [name] argument is used to locale of NumberFormat currency.
  ///
  /// [symbol] argument is used to symbol of NumberFormat currency.
  ///
  /// [decimalDigits] argument is used to decimalDigits of NumberFormat currency.
  ///
  /// [customPattern] argument is used to locale of NumberFormat currency.
  ///
  /// [turnOffGrouping] argument is used to locale of NumberFormat currency.
  ///
  /// [enableNegative] argument is used to enable negative value.
  ///
  /// [inputDirection] argument is used to set input direction.
  ///
  /// [minValue] argument is used to set min value.
  ///
  /// [maxValue] argument is used to set max value.
  ///
  /// [onChange] argument is used to set callback when value is changed.
  ///
  /// [maintainCursorPosition] argument is used to keep the cursor in place
  /// when editing in the middle of the text.
  factory CurrencyTextInputFormatter.currency({
    String? locale,
    String? name,
    String? symbol,
    int? decimalDigits,
    String? customPattern,
    bool turnOffGrouping = false,
    bool enableNegative = true,
    InputDirection inputDirection = InputDirection.right,
    num? minValue,
    num? maxValue,
    Function(String)? onChange,
    bool maintainCursorPosition = false,
  }) {
    final NumberFormat format = NumberFormat.currency(
      locale: locale,
      name: name,
      symbol: symbol,
      decimalDigits: decimalDigits,
      customPattern: customPattern,
    );

    if (turnOffGrouping) {
      format.turnOffGrouping();
    }

    return CurrencyTextInputFormatter._(
      format,
      enableNegative,
      inputDirection,
      minValue,
      maxValue,
      onChange,
      maintainCursorPosition,
    );
  }

  /// Builds an CurrencyTextInputFormatter with simpleCurrency the following parameters.
  ///
  /// [locale] argument is used to locale of NumberFormat currency.
  ///
  /// [name] argument is used to locale of NumberFormat currency.
  ///
  /// [decimalDigits] argument is used to decimalDigits of NumberFormat currency.
  ///
  /// [turnOffGrouping] argument is used to locale of NumberFormat currency.
  ///
  /// [enableNegative] argument is used to enable negative value.
  ///
  /// [inputDirection] argument is used to set input direction.
  ///
  /// [minValue] argument is used to set min value.
  ///
  /// [maxValue] argument is used to set max value.
  ///
  /// [onChange] argument is used to set callback when value is changed.
  ///
  /// [maintainCursorPosition] argument is used to keep the cursor in place
  /// when editing in the middle of the text.
  factory CurrencyTextInputFormatter.simpleCurrency({
    String? locale,
    String? name,
    int? decimalDigits,
    bool turnOffGrouping = false,
    bool enableNegative = true,
    InputDirection inputDirection = InputDirection.right,
    num? minValue,
    num? maxValue,
    Function(String)? onChange,
    bool maintainCursorPosition = false,
  }) {
    final NumberFormat format = NumberFormat.simpleCurrency(
      locale: locale,
      name: name,
      decimalDigits: decimalDigits,
    );

    if (turnOffGrouping) {
      format.turnOffGrouping();
    }

    return CurrencyTextInputFormatter._(
      format,
      enableNegative,
      inputDirection,
      minValue,
      maxValue,
      onChange,
      maintainCursorPosition,
    );
  }

  /// NumberFormat
  final NumberFormat format;

  /// Defaults `enableNegative` is true.
  ///
  /// Set to false if you want to disable negative numbers.
  final bool enableNegative;

  /// Defaults `inputDirection` is InputDirection.right.
  ///
  /// Set to InputDirection.left if you want to type from left.
  /// InputDirection.left cannot support formatting for now. You need to format
  /// your self.
  final InputDirection inputDirection;

  /// Defaults `minValue` is null.
  final num? minValue;

  /// Defaults `maxValue` is null.
  final num? maxValue;

  /// Callback when value is changed.
  /// You can use this to listen to value changes.
  /// e.g. onChange: (value) => print(value);
  final Function(String)? onChange;

  /// Defaults `maintainCursorPosition` is false (cursor jumps to the end).
  ///
  /// Set to true to keep the cursor where the user is editing.
  /// Only applies to InputDirection.right.
  final bool maintainCursorPosition;

  num _newNum = 0;
  String _newString = '';
  bool _isNegative = false;

  /// Returns the NumberFormat created on currency and simpleCurrency constructors
  NumberFormat get numberFormat {
    return format;
  }

  void _formatter(String newText) {
    _newNum = _parseStrToNum(newText);
    _newString = (_isNegative ? '-' : '') + format.format(_newNum).trim();
  }

  num _parseStrToNum(String text) {
    num value = num.tryParse(text) ?? 0;
    if (format.decimalDigits != null && format.decimalDigits! > 0) {
      value /= pow(10, format.decimalDigits!);
    }
    return value;
  }

  bool _isLessThanMinValue(num value) {
    if (minValue == null) {
      return false;
    }
    return value < minValue!;
  }

  bool _isMoreThanMaxValue(num value) {
    if (maxValue == null) {
      return false;
    }
    return value > maxValue!;
  }

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final bool isLeft = inputDirection == InputDirection.left;
    if (isLeft) {
      // Allow an empty field
      if (newValue.text.isEmpty) {
        _newNum = 0;
        _newString = '';
        return newValue;
      }

      final List<String> nums = newValue.text.split('.');
      if (nums.length > 2) {
        return oldValue;
      }
      if (nums.length == 2 && (nums[1].length > (format.decimalDigits ?? 2))) {
        return oldValue;
      }
      // Prevents the user from entering a dot or comma at the beginning of the text
      final double? v = double.tryParse(newValue.text);
      if (v == null) {
        return oldValue;
      }
      if (_isLessThanMinValue(v) || _isMoreThanMaxValue(v)) {
        return oldValue;
      }
      _newNum = v;
      _newString = newValue.text;
      return newValue;
    }

    // final bool isInsertedCharacter =
    //     oldValue.text.length + 1 == newValue.text.length &&
    //         newValue.text.startsWith(oldValue.text);
    // A replacement can shorten the text by one character without being a
    // deletion (for example, pasting "0.00" over a selected "10.00").
    final TextSelection oldSelection = oldValue.selection;
    final bool isReplacingSelection = oldSelection.isValid &&
        !oldSelection.isCollapsed &&
        oldSelection.end <= oldValue.text.length &&
        newValue.text.length >
            oldValue.text.length - (oldSelection.end - oldSelection.start);
    final bool isDeletion = oldValue.text.length - 1 == newValue.text.length &&
        !isReplacingSelection;
    final bool isRemovedCharacter =
        isDeletion && oldValue.text.startsWith(newValue.text);

    // Apparently, Flutter has a bug where the framework calls
    // formatEditUpdate twice, or even four times, after a backspace press (see
    // https://github.com/gtgalone/currency_text_input_formatter/issues/11).
    // However, only the first of these calls has inputs which are consistent
    // with a character insertion/removal at the end (which is the most common
    // use case of editing the TextField - the others being insertion/removal
    // in the middle, or pasting text onto the TextField). This condition
    // fixes a problem where a character wasn't properly erased after a
    // backspace press, when this Flutter bug was present. This comes at the
    // cost of losing insertion/removal in the middle and pasting text.
    // if (!isInsertedCharacter && !isRemovedCharacter) {
    //   return oldValue;
    // }

    final bool isNegative = enableNegative && newValue.text.startsWith('-');

    String newText =
        _toAsciiDigits(newValue.text).replaceAll(RegExp('[^0-9]'), '');

    // If the user wants to remove a digit, but the last character of the
    // formatted text is not a digit (for example, "1,00 €"), we need to remove
    // the digit manually.
    if (isRemovedCharacter && !_lastCharacterIsDigit(oldValue.text)) {
      final int length = newText.length - 1;
      newText = newText.substring(0, length > 0 ? length : 0);
    }

    final num value = _parseStrToNum(newText);
    final num signedValue = isNegative ? -value : value;

    if (_isLessThanMinValue(signedValue) || _isMoreThanMaxValue(signedValue)) {
      return oldValue;
    }

    _isNegative = isNegative;
    _formatter(newText);

    // Clear the field when it is emptied, or when deleting a character leaves
    // it at zero (e.g. backspace on "0.01"), but keep "0.00" when it is typed
    // or pasted.
    if (newText.isEmpty || (value == 0 && isDeletion)) {
      return TextEditingValue(
        text: _isNegative ? '-' : '',
        selection: TextSelection.collapsed(offset: _isNegative ? 1 : 0),
      );
    }

    if (onChange != null) {
      onChange!(_newString);
    }

    return TextEditingValue(
      text: _newString,
      selection: TextSelection.collapsed(
        offset: maintainCursorPosition
            ? _cursorOffset(newValue)
            : _newString.length,
      ),
    );
  }

  // Keeps the same number of digits to the right of the cursor, since
  // formatting only changes what is on the left (leading zeros, separators).
  int _cursorOffset(TextEditingValue newValue) {
    final int cursor = newValue.selection.end;
    if (cursor < 0 || cursor > newValue.text.length) {
      return _newString.length;
    }
    int digitsRight = _digit
        .allMatches(_toAsciiDigits(newValue.text.substring(cursor)))
        .length;
    if (digitsRight == 0) {
      return _newString.length;
    }
    final String newString = _toAsciiDigits(_newString);
    for (int i = newString.length - 1; i >= 0; i--) {
      if (_digit.hasMatch(newString[i]) && --digitsRight == 0) {
        return i;
      }
    }
    return 0;
  }

  static final RegExp _digit = RegExp('[0-9]');

  bool _lastCharacterIsDigit(String text) {
    final String lastChar = text.substring(text.length - 1);
    return _digit.hasMatch(_toAsciiDigits(lastChar));
  }

  // NumberFormat writes the digits of the locale, for example in fa or bn.
  // The length of the text doesn't change.
  String _toAsciiDigits(String text) {
    final int zero = format.symbols.ZERO_DIGIT.codeUnitAt(0);
    if (zero == 0x30) {
      return text;
    }
    return String.fromCharCodes(text.codeUnits.map(
      (int unit) =>
          unit >= zero && unit <= zero + 9 ? unit - zero + 0x30 : unit,
    ));
  }

  /// Get String type value with format such as `$ 2,000.00`
  String getFormattedValue() {
    return _newString;
  }

  /// Get num type value without format such as `2000.00`
  num getUnformattedValue() {
    // Avoid returning -0.0 for "-0.00".
    return _isNegative && _newNum != 0 ? (_newNum * -1) : _newNum;
  }

  /// Method for formatting value.
  /// You can use initialValue with this method.
  String formatString(String value) {
    if (enableNegative) {
      _isNegative = value.startsWith('-');
    } else {
      _isNegative = false;
    }

    final String newText =
        _toAsciiDigits(value).replaceAll(RegExp('[^0-9]'), '');
    _formatter(newText);
    return _newString;
  }

  /// Method for formatting value.
  /// You can use initialValue(double) with this method.
  String formatDouble(double value) {
    if (enableNegative) {
      _isNegative = value.isNegative;
    } else {
      _isNegative = false;
    }

    final String newText = value
        .toStringAsFixed(format.decimalDigits ?? 0)
        .replaceAll(RegExp('[^0-9]'), '');
    _formatter(newText);
    return _newString;
  }

  /// get double value
  double getDouble() {
    return getUnformattedValue().toDouble();
  }
}

/// Enum for input direction.
enum InputDirection {
  /// Left input direction
  left,

  /// Right input direction
  right,
}
