import 'package:flutter_test/flutter_test.dart';
import 'package:trustmedis_careezy/common/utils/bool_helpers.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';

void main() {
  group('test: text -> min 8 chars, has number, has symbol', () {
    bool func(String val) => BoolHelpers.textInMin8NSymbolNNumb(val);
    test('only text -> `foobar` -> false', () => expect(func('foobar'), false));
    test('text & numb -> `f0obar` -> false',
        () => expect(func('f0obar'), false));
    test('text, symbol, & numb [7 chars] -> `f0obar@` -> false',
        () => expect(func('f0obar@'), false));
    test('text, symbol, & numb [8 chars] -> `f0obar@1` -> true',
        () => expect(func('f0obar@1'), true));
    test('text, symbol, & numb [9 chars] -> `f0obar@1a` -> true',
        () => expect(func('f0obar@1a'), true));
    test('text, symbol, & numb [20 chars] -> `f0obar@1a  f0obar@1a!` -> true',
        () => expect(func('f0obar@1a f0obar@1a!'), true));
  });

  group(
      'date: greater than equal [DateTime? from | DateTime? to -> from > to] ',
      () {
    test(
      'from = 10m | to = 0m -> true',
      () => expect(
          BoolHelpers.dateGte(
            from: dateAddTime(minutes: 10),
          ),
          true),
    );
    test(
      'from = 0m | to = 10m -> false',
      () => expect(
          BoolHelpers.dateGte(
            to: dateAddTime(minutes: 10),
          ),
          false),
    );
    test(
      'from = 0m | to = 0m -> true',
      () {
        final now = DateTime.now();
        expect(BoolHelpers.dateGte(from: now, to: now), true);
      },
    );
  });

  group('date: greater than [DateTime? from | DateTime? to -> from > to] ', () {
    test(
      'from = 10m | to = 0m -> true',
      () => expect(
          BoolHelpers.dateGt(
            from: dateAddTime(minutes: 10),
          ),
          true),
    );
    test(
      'from = 0m | to = 10m -> false',
      () => expect(
          BoolHelpers.dateGt(
            to: dateAddTime(minutes: 10),
          ),
          false),
    );
    test(
      'from = 0m | to = 0m -> false',
      () {
        final now = DateTime.now();
        expect(BoolHelpers.dateGt(from: now, to: now), false);
      },
    );
  });
}
