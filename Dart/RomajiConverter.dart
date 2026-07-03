import 'RomajiMap.dart';

class RomajiConverter {
  static const int MAX_CHUNK_LEN = 8;

  static String? toHiragana(String? input) {
    if (input == null || input.isEmpty) {
      return input;
    }

    final n = input.length;
    final out = StringBuffer();
    var i = 0;

    while (i < n) {
      final max = MAX_CHUNK_LEN < n - i ? MAX_CHUNK_LEN : n - i;

      String? matched;
      var matchedLen = 0;

      for (var len = max; len >= 1; len--) {
        final chunk = input.substring(i, i + len);
        final kana = RomajiMap.find(chunk);

        if (kana != null) {
          matched = kana;
          matchedLen = len;
          break;
        }
      }

      if (matched != null) {
        out.write(matched);
        i += matchedLen;
      } else {
        out.write(input[i]);
        i++;
      }
    }

    return out.toString();
  }
}
