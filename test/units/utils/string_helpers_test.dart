import 'package:flutter_test/flutter_test.dart';
import 'package:trustmedis_careezy/common/utils/string_helpers.dart';

void main() {
  group('test: [n] -> [n] day | [n] days', () {
    String func(int val) => StringHelpers.parseDays(val);

    test('0 -> 0 day', () => expect(func(0), '0 day'));
    test('1 -> 1 day', () => expect(func(1), '1 day'));
    test('2 -> 2 days', () => expect(func(2), '2 days'));
    test('4 -> 4 days', () => expect(func(4), '4 days'));
  });

  group('test: Map -> searchParams[?foo=1&bar=0]', () {
    String func(Map<String, dynamic> val) => StringHelpers.makeParams(val);

    test('{foo:1,bar:0} -> ?foo=1&bar=0',
        () => expect(func({'foo': 1, 'bar': 0}), '?foo=1&bar=0'));
  });
}
