using System.Text;

public static class RomajiConverter
{
    private const int MaxChunkLen = 8;

    public static string? ToHiragana(string? input)
    {
        if (string.IsNullOrEmpty(input))
        {
            return input;
        }

        int n = input.Length;
        var outBuilder = new StringBuilder(n + 16);
        int i = 0;

        while (i < n)
        {
            int max = Math.Min(MaxChunkLen, n - i);

            string? matched = null;
            int matchedLen = 0;

            for (int len = max; len >= 1; len--)
            {
                string chunk = input.Substring(i, len);
                string? kana = RomajiMap.Find(chunk);

                if (kana != null)
                {
                    matched = kana;
                    matchedLen = len;
                    break;
                }
            }

            if (matched != null)
            {
                outBuilder.Append(matched);
                i += matchedLen;
            }
            else
            {
                outBuilder.Append(input[i]);
                i++;
            }
        }

        return outBuilder.ToString();
    }
}
