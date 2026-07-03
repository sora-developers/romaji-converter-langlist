#ifndef ROMAJI_CONVERTER_H
#define ROMAJI_CONVERTER_H

#include <string>

class RomajiConverter {
public:
    static std::string toHiragana(const std::string& input);

private:
    static constexpr int MAX_CHUNK_LEN = 8;
};

#endif
