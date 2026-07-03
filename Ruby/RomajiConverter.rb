require_relative 'RomajiMap'

class RomajiConverter
  MAX_CHUNK_LEN = 8

  def self.to_hiragana(text)
    return text if text.nil? || text.empty?

    n = text.length
    result = []
    i = 0

    while i < n
      max_len = [MAX_CHUNK_LEN, n - i].min

      matched = nil
      matched_len = 0

      max_len.downto(1) do |length|
        chunk = text[i, length]
        kana = RomajiMap.find(chunk)

        unless kana.nil?
          matched = kana
          matched_len = length
          break
        end
      end

      if matched
        result << matched
        i += matched_len
      else
        result << text[i]
        i += 1
      end
    end

    result.join
  end
end
