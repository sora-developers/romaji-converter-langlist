import java.util.HashMap;
import java.util.Map;

public final class RomajiMap {
    private static final Map<String, String> MAP = new HashMap<>();

    static {
        // --- ローマ字からひらがなへの変換マップ ---
        MAP.put("a", "あ"); MAP.put("i", "い"); MAP.put("u", "う"); MAP.put("e", "え"); MAP.put("o", "お");

        MAP.put("ka", "か"); MAP.put("ki", "き"); MAP.put("ku", "く"); MAP.put("ke", "け"); MAP.put("ko", "こ");

        MAP.put("sa", "さ"); MAP.put("shi", "し"); MAP.put("si", "し"); MAP.put("su", "す"); MAP.put("se", "せ"); MAP.put("so", "そ");

        MAP.put("ta", "た"); MAP.put("chi", "ち"); MAP.put("ti", "ち"); MAP.put("tsu", "つ"); MAP.put("tu", "つ");
        MAP.put("te", "て"); MAP.put("to", "と");

        MAP.put("na", "な"); MAP.put("ni", "に"); MAP.put("nu", "ぬ"); MAP.put("ne", "ね"); MAP.put("no", "の");

        MAP.put("ha", "は"); MAP.put("hi", "ひ"); MAP.put("fu", "ふ"); MAP.put("hu", "ふ"); MAP.put("he", "へ"); MAP.put("ho", "ほ");

        MAP.put("ma", "ま"); MAP.put("mi", "み"); MAP.put("mu", "む"); MAP.put("me", "め"); MAP.put("mo", "も");

        MAP.put("ya", "や"); MAP.put("yu", "ゆ"); MAP.put("yo", "よ");

        MAP.put("ra", "ら"); MAP.put("ri", "り"); MAP.put("ru", "る"); MAP.put("re", "れ"); MAP.put("ro", "ろ");

        MAP.put("wa", "わ"); MAP.put("wo", "を"); MAP.put("n", "ん");

        MAP.put("ga", "が"); MAP.put("gi", "ぎ"); MAP.put("gu", "ぐ"); MAP.put("ge", "げ"); MAP.put("go", "ご");

        MAP.put("za", "ざ"); MAP.put("ji", "じ"); MAP.put("zi", "じ"); MAP.put("zu", "ず"); MAP.put("ze", "ぜ"); MAP.put("zo", "ぞ");

        MAP.put("da", "だ"); MAP.put("de", "で"); MAP.put("do", "ど");

        MAP.put("ba", "ば"); MAP.put("bi", "び"); MAP.put("bu", "ぶ"); MAP.put("be", "べ"); MAP.put("bo", "ぼ");

        MAP.put("pa", "ぱ"); MAP.put("pi", "ぴ"); MAP.put("pu", "ぷ"); MAP.put("pe", "ぺ"); MAP.put("po", "ぽ");

        MAP.put("kya", "きゃ"); MAP.put("kyu", "きゅ"); MAP.put("kyo", "きょ");

        MAP.put("sha", "しゃ"); MAP.put("shu", "しゅ"); MAP.put("sho", "しょ");
        MAP.put("sya", "しゃ"); MAP.put("syu", "しゅ"); MAP.put("syo", "しょ");

        MAP.put("cha", "ちゃ"); MAP.put("chu", "ちゅ"); MAP.put("cho", "ちょ");
        MAP.put("tya", "ちゃ"); MAP.put("tyu", "ちゅ"); MAP.put("tyo", "ちょ");

        MAP.put("nya", "にゃ"); MAP.put("nyu", "にゅ"); MAP.put("nyo", "にょ");

        MAP.put("hya", "ひゃ"); MAP.put("hyu", "ひょ"); MAP.put("hyo", "ひょ");

        MAP.put("mya", "みゃ"); MAP.put("myu", "みゅ"); MAP.put("myo", "みょ");

        MAP.put("rya", "りゃ"); MAP.put("ryu", "りゅ"); MAP.put("ryo", "りょ");

        MAP.put("gya", "ぎゃ"); MAP.put("gyu", "ぎゅ"); MAP.put("gyo", "ぎょ");

        MAP.put("ja", "じゃ"); MAP.put("ju", "じゅ"); MAP.put("jo", "じょ");
        MAP.put("jya", "じゃ"); MAP.put("jyu", "じゅ"); MAP.put("jyo", "じょ");

        MAP.put("bya", "びゃ"); MAP.put("byu", "びゅ"); MAP.put("byo", "びょ");

        MAP.put("pya", "ぴゃ"); MAP.put("pyu", "ぴゅ"); MAP.put("pyo", "ぴょ");

        MAP.put("la", "ぁ"); MAP.put("li", "ぃ"); MAP.put("lu", "ぅ"); MAP.put("le", "ぇ"); MAP.put("lo", "ぉ");
        MAP.put("xa", "ぁ"); MAP.put("xi", "ぃ"); MAP.put("xu", "ぅ"); MAP.put("xe", "ぇ"); MAP.put("xo", "ぉ");

        MAP.put("lya", "ゃ"); MAP.put("lyi", "ぃ"); MAP.put("lyu", "ゅ"); MAP.put("lye", "ぇ"); MAP.put("lyo", "ょ");
        MAP.put("xya", "ゃ"); MAP.put("xyi", "ぃ"); MAP.put("xyu", "ゅ"); MAP.put("xye", "ぇ"); MAP.put("xyo", "ょ");

        MAP.put("ltu", "っ"); MAP.put("xtu", "っ");
        MAP.put("lwa", "ゎ"); MAP.put("xwa", "ゎ");

        MAP.put("va", "ゔぁ"); MAP.put("vi", "ゔぃ"); MAP.put("vu", "ゔ"); MAP.put("ve", "ゔぇ"); MAP.put("vo", "ゔぉ");
        MAP.put("vya", "ゔゃ"); MAP.put("vyu", "ゔゅ"); MAP.put("vyo", "ゔょ");

        MAP.put("she", "しぇ"); MAP.put("je", "じぇ"); MAP.put("che", "ちぇ");

        MAP.put("tsa", "つぁ"); MAP.put("tsi", "つぃ"); MAP.put("tse", "つぇ"); MAP.put("tso", "つぉ");

        MAP.put("dya", "ぢゃ"); MAP.put("dyu", "ぢゅ"); MAP.put("dyo", "ぢょ");

        MAP.put("dhi", "でぃ"); MAP.put("dhu", "でゅ");
        MAP.put("dha", "でゃ"); MAP.put("dhe", "でぇ"); MAP.put("dho", "でょ");

        MAP.put("fa", "ふぁ"); MAP.put("fi", "ふぃ"); MAP.put("fe", "ふぇ"); MAP.put("fo", "ふぉ");
        MAP.put("fyu", "ふゅ");

        MAP.put("kwa", "くぁ"); MAP.put("kwi", "くぃ"); MAP.put("kwe", "くぇ"); MAP.put("kwo", "くぉ");
        MAP.put("gwa", "ぐぁ"); MAP.put("gwi", "ぐぃ"); MAP.put("gwe", "ぐぇ"); MAP.put("gwo", "ぐぉ");

        MAP.put("ye", "いぇ"); MAP.put("wi", "うぃ"); MAP.put("we", "うぇ");

        MAP.put("nn", "ん");

        MAP.put(",", "、");
        MAP.put(".", "。");
        MAP.put("/", "/");
        MAP.put("(", "(");
        MAP.put(")", ")");
        MAP.put("@", "@");
        MAP.put("!", "!");
        MAP.put("?", "?");
        MAP.put("-", "-");
        MAP.put("#", "#");
        MAP.put("\\", "＼");
        MAP.put("+", "+");
        MAP.put(";", ";");
        MAP.put(":", ":");
        MAP.put("_", "_");
        MAP.put("%", "%");
        MAP.put("$", "$");
        MAP.put("&", "&");
        MAP.put("'", "'");
    }

    /**
     * ローマ字からひらがなへの変換
     * @param chunk 変換対象のローマ字
     * @return 対応するひらがな、対応がない場合は null
     */
    public static String find(String chunk) {
        if (chunk == null) return null;
        return MAP.get(chunk.toLowerCase());
    }
}
