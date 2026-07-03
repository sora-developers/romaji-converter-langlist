object RomajiConverter {

    private const val MAX_CHUNK_LEN = 8

    fun toHiragana(input: String?): String? {
        if (input.isNullOrEmpty()) return input

        val n = input.length

        return buildString(n + 16) {
            var i = 0

            while (i < n) {
                val max = minOf(MAX_CHUNK_LEN, n - i)

                var kana: String? = null
                var matchedLen = 0

                for (len in max downTo 1) {
                    RomajiMap.find(input.substring(i, i + len))?.let {
                        kana = it
                        matchedLen = len
                        return@let
                    }
                    if (kana != null) break
                }

                if (kana != null) {
                    append(kana)
                    i += matchedLen
                } else {
                    append(input[i])
                    i++
                }
            }
        }
    }
}
