RomajiConverter = {}

RomajiConverter.MAX_CHUNK_LEN = 8

--- @param input string|nil
--- @return string|nil
function RomajiConverter.toHiragana(input)
    if input == nil or input == '' then
        return input
    end

    local n = #input
    local out = ''
    local i = 1

    while i <= n do
        local max = math.min(RomajiConverter.MAX_CHUNK_LEN, n - i + 1)

        local matched = nil
        local matchedLen = 0

        for len = max, 1, -1 do
            local chunk = string.sub(input, i, i + len - 1)
            local kana = RomajiMap.find(chunk)

            if kana ~= nil then
                matched = kana
                matchedLen = len
                break
            end
        end

        if matched ~= nil then
            out = out .. matched
            i = i + matchedLen
        else
            out = out .. string.sub(input, i, i)
            i = i + 1
        end
    end

    return out
end
