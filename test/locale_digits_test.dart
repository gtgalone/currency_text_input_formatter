import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/number_symbols_data.dart';

void main() {
  TextEditingValue append(
      CurrencyTextInputFormatter formatter, TextEditingValue value, String s) {
    return formatter.formatEditUpdate(
        value, TextEditingValue(text: value.text + s));
  }

  group('Locale digits', () {
    test('typed digits accumulate in every locale', () {
      for (final String locale in numberFormatSymbols.keys.cast<String>()) {
        final CurrencyTextInputFormatter formatter =
            CurrencyTextInputFormatter.currency(
                locale: locale, decimalDigits: 2);
        TextEditingValue value = TextEditingValue.empty;
        for (final String digit in '12345'.split('')) {
          value = append(formatter, value, digit);
        }
        expect(formatter.getUnformattedValue(), 123.45, reason: locale);
      }
    });

    test('digits of the locale can be typed and deleted', () {
      final CurrencyTextInputFormatter formatter =
          CurrencyTextInputFormatter.currency(
              locale: 'bn', symbol: '', decimalDigits: 2);
      TextEditingValue value = TextEditingValue.empty;
      for (final String digit in '১২৩'.split('')) {
        value = append(formatter, value, digit);
      }
      expect(value.text, '১.২৩');

      value = formatter.formatEditUpdate(
          value, const TextEditingValue(text: '১.২'));
      expect(value.text, '০.১২');
      expect(formatter.getUnformattedValue(), 0.12);
    });

    test('formatString reads its own output', () {
      final CurrencyTextInputFormatter formatter =
          CurrencyTextInputFormatter.currency(locale: 'fa', decimalDigits: 2);
      final String formatted = formatter.formatString('123456');
      expect(formatter.formatString(formatted), formatted);
      expect(formatter.getUnformattedValue(), 1234.56);
    });

    test('maintainCursorPosition finds the digits of the locale', () {
      final CurrencyTextInputFormatter formatter =
          CurrencyTextInputFormatter.currency(
              locale: 'bn',
              symbol: '',
              decimalDigits: 2,
              maintainCursorPosition: true);
      final TextEditingValue value = formatter.formatEditUpdate(
        const TextEditingValue(text: '১৫.২৩'),
        const TextEditingValue(
          text: '১৪৫.২৩',
          selection: TextSelection.collapsed(offset: 2),
        ),
      );
      expect(value.text, '১৪৫.২৩');
      expect(value.selection.baseOffset, 2);
    });
  });
}
