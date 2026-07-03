<?php

final class RomajiConverter
{
    private const int MAX_CHUNK_LEN = 8;

    public static function toHiragana(?string $input): ?string
    {
        if ($input === null || $input === '') {
            return $input;
        }

        $n = strlen($input);
        $out = '';

        $i = 0;

        while ($i < $n) {
            $max = min(self::MAX_CHUNK_LEN, $n - $i);

            $matched = null;
            $matchedLen = 0;

            for ($len = $max; $len >= 1; $len--) {
                $chunk = substr($input, $i, $len);
                $kana = RomajiMap::find($chunk);

                if ($kana !== null) {
                    $matched = $kana;
                    $matchedLen = $len;
                    break;
                }
            }

            if ($matched !== null) {
                $out .= $matched;
                $i += $matchedLen;
            } else {
                $out .= $input[$i];
                $i++;
            }
        }

        return $out;
    }
}
