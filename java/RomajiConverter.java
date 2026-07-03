public final class RomajiConverter {

    private static final int MAX_CHUNK_LEN = 8;

    public static String toHiragana(String input) {
        if (input == null || input.isEmpty()) return input;

        int n = input.length();
        StringBuilder out = new StringBuilder(n + 16);
        int i = 0;

        while (i < n) {
            int max = Math.min(MAX_CHUNK_LEN, n - i);

            String matched = null;
            int matchedLen = 0;

            for (int len = max; len >= 1; len--) {
                String chunk = input.substring(i, i + len);
                String kana = RomajiMap.find(chunk);
                if (kana != null) {
                    matched = kana;
                    matchedLen = len;
                    break;
                }
            }

            if (matched != null) {
                out.append(matched);
                i += matchedLen;
            } else {
                out.append(input.charAt(i));
                i++;
            }
        }
        return out.toString();
    }
}
