abstract class BoolHelpers {
  // text -> min 8 chars, has symbol, has number
  static bool textInMin8NSymbolNNumb(String value) => RegExp(
          r'''^(?=.*[A-Za-z])(?=.*\d)(?=.*[ !"#$%&'()*+,-./:;<=>?@[\]^_`{|}~])[A-Za-z\d !"#$%&'()*+,-./:;<=>?@[\]^_`{|}~]{8,}$''')
      .hasMatch(value);

  static bool dateGte({DateTime? from, DateTime? to}) {
    DateTime now = DateTime.now();

    return (from ?? now).difference((to ?? now)).inSeconds >= 0;
  }

  static bool dateGt({DateTime? from, DateTime? to}) {
    DateTime now = DateTime.now();

    return (from ?? now).difference((to ?? now)).inSeconds > 0;
  }
}
