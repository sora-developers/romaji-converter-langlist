enum RomajiConverter {
    private static let MAX_CHUNK_LEN = 8

    static func toHiragana(_ input: String?) -> String? {
        guard let input = input, !input.isEmpty else {
            return input
        }

        var out = ""
        out.reserveCapacity(input.count + 16)

        var i = input.startIndex

        while i < input.endIndex {
            let remaining = input.distance(from: i, to: input.endIndex)
            let max = min(MAX_CHUNK_LEN, remaining)

            var matched: String?
            var matchedLen = 0

            for len in stride(from: max, through: 1, by: -1) {
                let end = input.index(i, offsetBy: len)
                let chunk = String(input[i..<end])

                if let kana = RomajiMap.find(chunk) {
                    matched = kana
                    matchedLen = len
                    break
                }
            }

            if let matched = matched {
                out += matched
                i = input.index(i, offsetBy: matchedLen)
            } else {
                out.append(input[i])
                i = input.index(after: i)
            }
        }

        return out
    }
}
