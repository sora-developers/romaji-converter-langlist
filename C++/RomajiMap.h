#ifndef ROMAJI_MAP_H
#define ROMAJI_MAP_H

#include <optional>
#include <string>

class RomajiMap {
public:
    /**
     * ローマ字からひらがなへの変換
     * @param chunk 変換対象のローマ字
     * @return 対応するひらがな、対応がない場合は std::nullopt
     */
    static std::optional<std::string> find(const std::string& chunk);
};

#endif
