import { RomajiMap } from "./RomajiMap";

export class RomajiConverter {
    static readonly MAX_CHUNK_LEN = 8;

    static toHiragana(input: string | null | undefined): string | null | undefined {
        if (input == null || input === "") {
            return input;
        }

        const n = input.length;
        let out = "";
        let i = 0;

        while (i < n) {
            const max = Math.min(RomajiConverter.MAX_CHUNK_LEN, n - i);

            let matched: string | null = null;
            let matchedLen = 0;

            for (let len = max; len >= 1; len--) {
                const chunk = input.substring(i, i + len);
                const kana = RomajiMap.find(chunk);

                if (kana != null) {
                    matched = kana;
                    matchedLen = len;
                    break;
                }
            }

            if (matched != null) {
                out += matched;
                i += matchedLen;
            } else {
                out += input[i];
                i++;
            }
        }

        return out;
    }
}
