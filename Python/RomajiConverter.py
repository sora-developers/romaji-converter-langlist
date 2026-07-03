from RomajiMap import RomajiMap

class RomajiConverter:
    MAX_CHUNK_LEN = 8

    @classmethod
    def to_hiragana(cls, text: str | None) -> str | None:
        if not text:
            return text

        n = len(text)
        result = []
        i = 0

        while i < n:
            max_len = min(cls.MAX_CHUNK_LEN, n - i)

            matched = None
            matched_len = 0

            for length in range(max_len, 0, -1):
                chunk = text[i:i + length]
                kana = RomajiMap.find(chunk)

                if kana is not None:
                    matched = kana
                    matched_len = length
                    break

            if matched is not None:
                result.append(matched)
                i += matched_len
            else:
                result.append(text[i])
                i += 1

        return "".join(result)
