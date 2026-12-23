import 'package:flutter_test/flutter_test.dart';

import 'package:expense_manager_final/utils/amount_input.dart';

void main() {
  String type(String keys) => keys
      .split('')
      .map((String k) => k == '<' ? AmountKey.backspace : k)
      .fold<String>('', applyAmountKey);

  test('keypad rules', () {
    expect(type('12.40'), '12.40');
    expect(type('12.405'), '12.40', reason: 'two decimals max');
    expect(type('.5'), '0.5');
    expect(type('1..2'), '1.2');
    expect(type('007'), '7', reason: 'no leading zeros');
    expect(type('12<'), '1');
    expect(type('<'), '');
    expect(type('1234567890'), '123456789', reason: '9 whole digits max');
    expect(() => applyAmountKey('', 'x'), throwsArgumentError);
  });

  test('amount field formatter', () {
    String format(String text) => AmountEntryFormatter()
        .formatEditUpdate(TextEditingValue.empty, TextEditingValue(text: text))
        .text;
    expect(format('12,4'), '12.4', reason: 'comma keyboards');
    expect(format('.5'), '0.5');
    expect(format('007'), '7');
    expect(format('12.405'), '12.40');
    expect(format('a1'), '1');
    expect(format(''), '');
  });

  test('parse and format', () {
    expect(parseAmountMinor(''), 0);
    expect(parseAmountMinor('12'), 1200);
    expect(parseAmountMinor('12.'), 1200);
    expect(parseAmountMinor('12.4'), 1240);
    expect(parseAmountMinor('0.05'), 5);
    expect(minorToAmountInput(1240), '12.40');
    expect(minorToAmountInput(1200), '12');
    expect(minorToAmountInput(0), '');
  });
}
