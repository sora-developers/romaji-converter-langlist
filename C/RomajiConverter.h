#ifndef ROMAJI_CONVERTER_H
#define ROMAJI_CONVERTER_H

/**
 * @param input ローマ字文字列（NULL の場合は NULL を返す）
 * @return ひらがな文字列（呼び出し側で free する）
 */
char *RomajiConverter_toHiragana(const char *input);

#endif
