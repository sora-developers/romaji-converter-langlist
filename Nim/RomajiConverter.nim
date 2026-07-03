import std/[strutils, options]
import RomajiMap

type RomajiConverter* = object

const MAX_CHUNK_LEN* = 8

proc toHiragana*(_: typedesc[RomajiConverter]; input: string): string =
  if input.len == 0:
    return input

  let n = input.len
  var out = ""
  var i = 0

  while i < n:
    let maxLen = min(MAX_CHUNK_LEN, n - i)
    var matched: Option[string] = none(string)
    var matchedLen = 0

    for len in countdown(maxLen, 1):
      let chunk = input[i ..< i + len]
      let kana = RomajiMap.find(chunk)
      if kana.isSome:
        matched = kana
        matchedLen = len
        break

    if matched.isSome:
      out.add matched.get()
      i += matchedLen
    else:
      out.add input[i]
      i += 1

  out
