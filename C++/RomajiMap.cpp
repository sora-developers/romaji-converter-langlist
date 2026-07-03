#include "RomajiMap.h"

#include <algorithm>
#include <cctype>
#include <unordered_map>

static std::string toLower(const std::string& s) {
    std::string result = s;
    std::transform(result.begin(), result.end(), result.begin(), [](unsigned char c) {
        return static_cast<char>(std::tolower(c));
    });
    return result;
}

static const std::unordered_map<std::string, std::string>& getMap() {
    static const std::unordered_map<std::string, std::string> map = {
        // --- ローマ字からひらがなへの変換マップ ---
        {"a", "あ"}, {"i", "い"}, {"u", "う"}, {"e", "え"}, {"o", "お"},

        {"ka", "か"}, {"ki", "き"}, {"ku", "く"}, {"ke", "け"}, {"ko", "こ"},

        {"sa", "さ"}, {"shi", "し"}, {"si", "し"}, {"su", "す"}, {"se", "せ"}, {"so", "そ"},

        {"ta", "た"}, {"chi", "ち"}, {"ti", "ち"}, {"tsu", "つ"}, {"tu", "つ"},
        {"te", "て"}, {"to", "と"},

        {"na", "な"}, {"ni", "に"}, {"nu", "ぬ"}, {"ne", "ね"}, {"no", "の"},

        {"ha", "は"}, {"hi", "ひ"}, {"fu", "ふ"}, {"hu", "ふ"}, {"he", "へ"}, {"ho", "ほ"},

        {"ma", "ま"}, {"mi", "み"}, {"mu", "む"}, {"me", "め"}, {"mo", "も"},

        {"ya", "や"}, {"yu", "ゆ"}, {"yo", "よ"},

        {"ra", "ら"}, {"ri", "り"}, {"ru", "る"}, {"re", "れ"}, {"ro", "ろ"},

        {"wa", "わ"}, {"wo", "を"}, {"n", "ん"},

        {"ga", "が"}, {"gi", "ぎ"}, {"gu", "ぐ"}, {"ge", "げ"}, {"go", "ご"},

        {"za", "ざ"}, {"ji", "じ"}, {"zi", "じ"}, {"zu", "ず"}, {"ze", "ぜ"}, {"zo", "ぞ"},

        {"da", "だ"}, {"de", "で"}, {"do", "ど"},

        {"ba", "ば"}, {"bi", "び"}, {"bu", "ぶ"}, {"be", "べ"}, {"bo", "ぼ"},

        {"pa", "ぱ"}, {"pi", "ぴ"}, {"pu", "ぷ"}, {"pe", "ぺ"}, {"po", "ぽ"},

        {"kya", "きゃ"}, {"kyu", "きゅ"}, {"kyo", "きょ"},

        {"sha", "しゃ"}, {"shu", "しゅ"}, {"sho", "しょ"},
        {"sya", "しゃ"}, {"syu", "しゅ"}, {"syo", "しょ"},

        {"cha", "ちゃ"}, {"chu", "ちゅ"}, {"cho", "ちょ"},
        {"tya", "ちゃ"}, {"tyu", "ちゅ"}, {"tyo", "ちょ"},

        {"nya", "にゃ"}, {"nyu", "にゅ"}, {"nyo", "にょ"},

        {"hya", "ひゃ"}, {"hyu", "ひゅ"}, {"hyo", "ひょ"},

        {"mya", "みゃ"}, {"myu", "みゅ"}, {"myo", "みょ"},

        {"rya", "りゃ"}, {"ryu", "りゅ"}, {"ryo", "りょ"},

        {"gya", "ぎゃ"}, {"gyu", "ぎゅ"}, {"gyo", "ぎょ"},

        {"ja", "じゃ"}, {"ju", "じゅ"}, {"jo", "じょ"},
        {"jya", "じゃ"}, {"jyu", "じゅ"}, {"jyo", "じょ"},

        {"bya", "びゃ"}, {"byu", "びゅ"}, {"byo", "びょ"},

        {"pya", "ぴゃ"}, {"pyu", "ぴゅ"}, {"pyo", "ぴょ"},

        {"la", "ぁ"}, {"li", "ぃ"}, {"lu", "ぅ"}, {"le", "ぇ"}, {"lo", "ぉ"},
        {"xa", "ぁ"}, {"xi", "ぃ"}, {"xu", "ぅ"}, {"xe", "ぇ"}, {"xo", "ぉ"},

        {"lya", "ゃ"}, {"lyi", "ぃ"}, {"lyu", "ゅ"}, {"lye", "ぇ"}, {"lyo", "ょ"},
        {"xya", "ゃ"}, {"xyi", "ぃ"}, {"xyu", "ゅ"}, {"xye", "ぇ"}, {"xyo", "ょ"},

        {"ltu", "っ"}, {"xtu", "っ"},
        {"lwa", "ゎ"}, {"xwa", "ゎ"},

        {"va", "ゔぁ"}, {"vi", "ゔぃ"}, {"vu", "ゔ"}, {"ve", "ゔぇ"}, {"vo", "ゔぉ"},
        {"vya", "ゔゃ"}, {"vyu", "ゔゅ"}, {"vyo", "ゔょ"},

        {"she", "しぇ"}, {"je", "じぇ"}, {"che", "ちぇ"},

        {"tsa", "つぁ"}, {"tsi", "つぃ"}, {"tse", "つぇ"}, {"tso", "つぉ"},

        {"dya", "ぢゃ"}, {"dyu", "ぢゅ"}, {"dyo", "ぢょ"},

        {"dhi", "でぃ"}, {"dhu", "でゅ"},
        {"dha", "でゃ"}, {"dhe", "でぇ"}, {"dho", "でょ"},

        {"fa", "ふぁ"}, {"fi", "ふぃ"}, {"fe", "ふぇ"}, {"fo", "ふぉ"},
        {"fyu", "ふゅ"},

        {"kwa", "くぁ"}, {"kwi", "くぃ"}, {"kwe", "くぇ"}, {"kwo", "くぉ"},
        {"gwa", "ぐぁ"}, {"gwi", "ぐぃ"}, {"gwe", "ぐぇ"}, {"gwo", "ぐぉ"},

        {"ye", "いぇ"}, {"wi", "うぃ"}, {"we", "うぇ"},

        {"nn", "ん"},

        {",", "、"},
        {".", "。"},
        {"/", "/"},
        {"(", "("},
        {")", ")"},
        {"@", "@"},
        {"!", "!"},
        {"?", "?"},
        {"-", "-"},
        {"#", "#"},
        {"\\", "＼"},
        {"+", "+"},
        {";", ";"},
        {":", ":"},
        {"_", "_"},
        {"%", "%"},
        {"$", "$"},
        {"&", "&"},
        {"'", "'"},
    };
    return map;
}

std::optional<std::string> RomajiMap::find(const std::string& chunk) {
    if (chunk.empty()) {
        return std::nullopt;
    }

    const auto& map = getMap();
    auto it = map.find(toLower(chunk));
    if (it == map.end()) {
        return std::nullopt;
    }

    return it->second;
}
