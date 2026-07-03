#include "RomajiConverter.h"
#include "RomajiMap.h"

std::string RomajiConverter::toHiragana(const std::string& input) {
    if (input.empty()) {
        return input;
    }

    const int n = static_cast<int>(input.size());
    std::string out;
    out.reserve(static_cast<size_t>(n) + 16);

    int i = 0;
    while (i < n) {
        int max = MAX_CHUNK_LEN;
        if (n - i < max) {
            max = n - i;
        }

        std::optional<std::string> matched;
        int matchedLen = 0;

        for (int len = max; len >= 1; len--) {
            auto kana = RomajiMap::find(input.substr(static_cast<size_t>(i), static_cast<size_t>(len)));
            if (kana.has_value()) {
                matched = kana;
                matchedLen = len;
                break;
            }
        }

        if (matched.has_value()) {
            out += *matched;
            i += matchedLen;
        } else {
            out += input[static_cast<size_t>(i)];
            i++;
        }
    }

    return out;
}
