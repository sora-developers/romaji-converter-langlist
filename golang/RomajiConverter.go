package romaji

import "strings"

const MaxChunkLen = 8

func ToHiragana(input string) string {
	if input == "" {
		return input
	}

	var out strings.Builder
	out.Grow(len(input) + 16)

	n := len(input)
	i := 0

	for i < n {
		max := MaxChunkLen
		if n-i < max {
			max = n - i
		}

		matched := ""
		matchedLen := 0

		for length := max; length >= 1; length-- {
			chunk := input[i : i+length]

			if kana, ok := Find(chunk); ok {
				matched = kana
				matchedLen = length
				break
			}
		}

		if matchedLen > 0 {
			out.WriteString(matched)
			i += matchedLen
		} else {
			out.WriteByte(input[i])
			i++
		}
	}

	return out.String()
}
