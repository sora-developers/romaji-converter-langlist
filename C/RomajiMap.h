#ifndef ROMAJI_MAP_H
#define ROMAJI_MAP_H

/**
 * ローマ字からひらがなへの変換
 * @param chunk 変換対象のローマ字
 * @return 対応するひらがな、対応がない場合は NULL
 */
const char *RomajiMap_find(const char *chunk);

#endif
