package RomajiMap is

   -- ローマ字からひらがなへの変換
   -- Chunk: 変換対象のローマ字
   -- 対応するひらがな、対応がない場合は空文字列
   function Find (Chunk : String) return String;

end RomajiMap;
