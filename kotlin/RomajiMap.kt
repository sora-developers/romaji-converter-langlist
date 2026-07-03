object RomajiMap {
    private val MAP = mapOf(
        // --- ローマ字からひらがなへの変換マップ ---
        "a" to "あ", "i" to "い", "u" to "う", "e" to "え", "o" to "お",

        "ka" to "か", "ki" to "き", "ku" to "く", "ke" to "け", "ko" to "こ",

        "sa" to "さ", "shi" to "し", "si" to "し", "su" to "す", "se" to "せ", "so" to "そ",

        "ta" to "た", "chi" to "ち", "ti" to "ち", "tsu" to "つ", "tu" to "つ",
        "te" to "て", "to" to "と",

        "na" to "な", "ni" to "に", "nu" to "ぬ", "ne" to "ね", "no" to "の",

        "ha" to "は", "hi" to "ひ", "fu" to "ふ", "hu" to "ふ", "he" to "へ", "ho" to "ほ",

        "ma" to "ま", "mi" to "み", "mu" to "む", "me" to "め", "mo" to "も",

        "ya" to "や", "yu" to "ゆ", "yo" to "よ",

        "ra" to "ら", "ri" to "り", "ru" to "る", "re" to "れ", "ro" to "ろ",

        "wa" to "わ", "wo" to "を", "n" to "ん",

        "ga" to "が", "gi" to "ぎ", "gu" to "ぐ", "ge" to "げ", "go" to "ご",

        "za" to "ざ", "ji" to "じ", "zi" to "じ", "zu" to "ず", "ze" to "ぜ", "zo" to "ぞ",

        "da" to "だ", "de" to "で", "do" to "ど",

        "ba" to "ば", "bi" to "び", "bu" to "ぶ", "be" to "べ", "bo" to "ぼ",

        "pa" to "ぱ", "pi" to "ぴ", "pu" to "ぷ", "pe" to "ぺ", "po" to "ぽ",

        "kya" to "きゃ", "kyu" to "きゅ", "kyo" to "きょ",

        "sha" to "しゃ", "shu" to "しゅ", "sho" to "しょ",
        "sya" to "しゃ", "syu" to "しゅ", "syo" to "しょ",

        "cha" to "ちゃ", "chu" to "ちゅ", "cho" to "ちょ",
        "tya" to "ちゃ", "tyu" to "ちゅ", "tyo" to "ちょ",

        "nya" to "にゃ", "nyu" to "にゅ", "nyo" to "にょ",

        "hya" to "ひゃ", "hyu" to "ひゅ", "hyo" to "ひょ",

        "mya" to "みゃ", "myu" to "みゅ", "myo" to "みょ",

        "rya" to "りゃ", "ryu" to "りゅ", "ryo" to "りょ",

        "gya" to "ぎゃ", "gyu" to "ぎゅ", "gyo" to "ぎょ",

        "ja" to "じゃ", "ju" to "じゅ", "jo" to "じょ",
        "jya" to "じゃ", "jyu" to "じゅ", "jyo" to "じょ",

        "bya" to "びゃ", "byu" to "びゅ", "byo" to "びょ",

        "pya" to "ぴゃ", "pyu" to "ぴゅ", "pyo" to "ぴょ",

        "la" to "ぁ", "li" to "ぃ", "lu" to "ぅ", "le" to "ぇ", "lo" to "ぉ",
        "xa" to "ぁ", "xi" to "ぃ", "xu" to "ぅ", "xe" to "ぇ", "xo" to "ぉ",

        "lya" to "ゃ", "lyi" to "ぃ", "lyu" to "ゅ", "lye" to "ぇ", "lyo" to "ょ",
        "xya" to "ゃ", "xyi" to "ぃ", "xyu" to "ゅ", "xye" to "ぇ", "xyo" to "ょ",

        "ltu" to "っ", "xtu" to "っ",
        "lwa" to "ゎ", "xwa" to "ゎ",

        "va" to "ゔぁ", "vi" to "ゔぃ", "vu" to "ゔ", "ve" to "ゔぇ", "vo" to "ゔぉ",
        "vya" to "ゔゃ", "vyu" to "ゔゅ", "vyo" to "ゔょ",

        "she" to "しぇ", "je" to "じぇ", "che" to "ちぇ",

        "tsa" to "つぁ", "tsi" to "つぃ", "tse" to "つぇ", "tso" to "つぉ",

        "dya" to "ぢゃ", "dyu" to "ぢゅ", "dyo" to "ぢょ",

        "dhi" to "でぃ", "dhu" to "でゅ",
        "dha" to "でゃ", "dhe" to "でぇ", "dho" to "でょ",

        "fa" to "ふぁ", "fi" to "ふぃ", "fe" to "ふぇ", "fo" to "ふぉ",
        "fyu" to "ふゅ",

        "kwa" to "くぁ", "kwi" to "くぃ", "kwe" to "くぇ", "kwo" to "くぉ",
        "gwa" to "ぐぁ", "gwi" to "ぐぃ", "gwe" to "ぐぇ", "gwo" to "ぐぉ",

        "ye" to "いぇ", "wi" to "うぃ", "we" to "うぇ",

        "nn" to "ん",

        "," to "、",
        "." to "。",
        "/" to "/",
        "(" to "(",
        ")" to ")",
        "@" to "@",
        "!" to "!",
        "?" to "?",
        "-" to "-",
        "#" to "#",
        "\\" to "＼",
        "+" to "+",
        ";" to ";",
        ":" to ":",
        "_" to "_",
        "%" to "%",
        "$" to "$",
        "&" to "&",
        "'" to "'"
    )

    /**
     * ローマ字からひらがなへの変換
     * @param chunk 変換対象のローマ字
     * @return 対応するひらがな、対応がない場合は null
     */
    fun find(chunk: String?): String? {
        return chunk?.lowercase()?.let { MAP[it] }
    }
}
