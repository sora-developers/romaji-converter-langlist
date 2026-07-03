package body RomajiMap is

   type Map_Entry is record
      Key   : access constant String;
      Value : access constant String;
   end record;

   type Map_Table is array (Positive range <>) of Map_Entry;

   Map : constant Map_Table := (
      -- --- ローマ字からひらがなへの変換マップ ---
      1  => (Key => "a"'Access,    Value => "あ"'Access),
      2  => (Key => "i"'Access,    Value => "い"'Access),
      3  => (Key => "u"'Access,    Value => "う"'Access),
      4  => (Key => "e"'Access,    Value => "え"'Access),
      5  => (Key => "o"'Access,    Value => "お"'Access),

      6  => (Key => "ka"'Access,   Value => "か"'Access),
      7  => (Key => "ki"'Access,   Value => "き"'Access),
      8  => (Key => "ku"'Access,   Value => "く"'Access),
      9  => (Key => "ke"'Access,   Value => "け"'Access),
      10 => (Key => "ko"'Access,   Value => "こ"'Access),

      11 => (Key => "sa"'Access,   Value => "さ"'Access),
      12 => (Key => "shi"'Access,  Value => "し"'Access),
      13 => (Key => "si"'Access,   Value => "し"'Access),
      14 => (Key => "su"'Access,   Value => "す"'Access),
      15 => (Key => "se"'Access,   Value => "せ"'Access),
      16 => (Key => "so"'Access,   Value => "そ"'Access),

      17 => (Key => "ta"'Access,   Value => "た"'Access),
      18 => (Key => "chi"'Access,  Value => "ち"'Access),
      19 => (Key => "ti"'Access,   Value => "ち"'Access),
      20 => (Key => "tsu"'Access,  Value => "つ"'Access),
      21 => (Key => "tu"'Access,   Value => "つ"'Access),
      22 => (Key => "te"'Access,   Value => "て"'Access),
      23 => (Key => "to"'Access,   Value => "と"'Access),

      24 => (Key => "na"'Access,   Value => "な"'Access),
      25 => (Key => "ni"'Access,   Value => "に"'Access),
      26 => (Key => "nu"'Access,   Value => "ぬ"'Access),
      27 => (Key => "ne"'Access,   Value => "ね"'Access),
      28 => (Key => "no"'Access,   Value => "の"'Access),

      29 => (Key => "ha"'Access,   Value => "は"'Access),
      30 => (Key => "hi"'Access,   Value => "ひ"'Access),
      31 => (Key => "fu"'Access,   Value => "ふ"'Access),
      32 => (Key => "hu"'Access,   Value => "ふ"'Access),
      33 => (Key => "he"'Access,   Value => "へ"'Access),
      34 => (Key => "ho"'Access,   Value => "ほ"'Access),

      35 => (Key => "ma"'Access,   Value => "ま"'Access),
      36 => (Key => "mi"'Access,   Value => "み"'Access),
      37 => (Key => "mu"'Access,   Value => "む"'Access),
      38 => (Key => "me"'Access,   Value => "め"'Access),
      39 => (Key => "mo"'Access,   Value => "も"'Access),

      40 => (Key => "ya"'Access,   Value => "や"'Access),
      41 => (Key => "yu"'Access,   Value => "ゆ"'Access),
      42 => (Key => "yo"'Access,   Value => "よ"'Access),

      43 => (Key => "ra"'Access,   Value => "ら"'Access),
      44 => (Key => "ri"'Access,   Value => "り"'Access),
      45 => (Key => "ru"'Access,   Value => "る"'Access),
      46 => (Key => "re"'Access,   Value => "れ"'Access),
      47 => (Key => "ro"'Access,   Value => "ろ"'Access),

      48 => (Key => "wa"'Access,   Value => "わ"'Access),
      49 => (Key => "wo"'Access,   Value => "を"'Access),
      50 => (Key => "n"'Access,    Value => "ん"'Access),

      51 => (Key => "ga"'Access,   Value => "が"'Access),
      52 => (Key => "gi"'Access,   Value => "ぎ"'Access),
      53 => (Key => "gu"'Access,   Value => "ぐ"'Access),
      54 => (Key => "ge"'Access,   Value => "げ"'Access),
      55 => (Key => "go"'Access,   Value => "ご"'Access),

      56 => (Key => "za"'Access,   Value => "ざ"'Access),
      57 => (Key => "ji"'Access,   Value => "じ"'Access),
      58 => (Key => "zi"'Access,   Value => "じ"'Access),
      59 => (Key => "zu"'Access,   Value => "ず"'Access),
      60 => (Key => "ze"'Access,   Value => "ぜ"'Access),
      61 => (Key => "zo"'Access,   Value => "ぞ"'Access),

      62 => (Key => "da"'Access,   Value => "だ"'Access),
      63 => (Key => "de"'Access,   Value => "で"'Access),
      64 => (Key => "do"'Access,   Value => "ど"'Access),

      65 => (Key => "ba"'Access,   Value => "ば"'Access),
      66 => (Key => "bi"'Access,   Value => "び"'Access),
      67 => (Key => "bu"'Access,   Value => "ぶ"'Access),
      68 => (Key => "be"'Access,   Value => "べ"'Access),
      69 => (Key => "bo"'Access,   Value => "ぼ"'Access),

      70 => (Key => "pa"'Access,   Value => "ぱ"'Access),
      71 => (Key => "pi"'Access,   Value => "ぴ"'Access),
      72 => (Key => "pu"'Access,   Value => "ぷ"'Access),
      73 => (Key => "pe"'Access,   Value => "ぺ"'Access),
      74 => (Key => "po"'Access,   Value => "ぽ"'Access),

      75 => (Key => "kya"'Access,  Value => "きゃ"'Access),
      76 => (Key => "kyu"'Access,  Value => "きゅ"'Access),
      77 => (Key => "kyo"'Access,  Value => "きょ"'Access),

      78 => (Key => "sha"'Access,  Value => "しゃ"'Access),
      79 => (Key => "shu"'Access,  Value => "しゅ"'Access),
      80 => (Key => "sho"'Access,  Value => "しょ"'Access),
      81 => (Key => "sya"'Access,  Value => "しゃ"'Access),
      82 => (Key => "syu"'Access,  Value => "しゅ"'Access),
      83 => (Key => "syo"'Access,  Value => "しょ"'Access),

      84 => (Key => "cha"'Access,  Value => "ちゃ"'Access),
      85 => (Key => "chu"'Access,  Value => "ちゅ"'Access),
      86 => (Key => "cho"'Access,  Value => "ちょ"'Access),
      87 => (Key => "tya"'Access,  Value => "ちゃ"'Access),
      88 => (Key => "tyu"'Access,  Value => "ちゅ"'Access),
      89 => (Key => "tyo"'Access,  Value => "ちょ"'Access),

      90 => (Key => "nya"'Access,  Value => "にゃ"'Access),
      91 => (Key => "nyu"'Access,  Value => "にゅ"'Access),
      92 => (Key => "nyo"'Access,  Value => "にょ"'Access),

      93 => (Key => "hya"'Access,  Value => "ひゃ"'Access),
      94 => (Key => "hyu"'Access,  Value => "ひゅ"'Access),
      95 => (Key => "hyo"'Access,  Value => "ひょ"'Access),

      96 => (Key => "mya"'Access,  Value => "みゃ"'Access),
      97 => (Key => "myu"'Access,  Value => "みゅ"'Access),
      98 => (Key => "myo"'Access,  Value => "みょ"'Access),

      99 => (Key => "rya"'Access,  Value => "りゃ"'Access),
      100 => (Key => "ryu"'Access, Value => "りゅ"'Access),
      101 => (Key => "ryo"'Access, Value => "りょ"'Access),

      102 => (Key => "gya"'Access, Value => "ぎゃ"'Access),
      103 => (Key => "gyu"'Access, Value => "ぎゅ"'Access),
      104 => (Key => "gyo"'Access, Value => "ぎょ"'Access),

      105 => (Key => "ja"'Access,  Value => "じゃ"'Access),
      106 => (Key => "ju"'Access,  Value => "じゅ"'Access),
      107 => (Key => "jo"'Access,  Value => "じょ"'Access),
      108 => (Key => "jya"'Access, Value => "じゃ"'Access),
      109 => (Key => "jyu"'Access, Value => "じゅ"'Access),
      110 => (Key => "jyo"'Access, Value => "じょ"'Access),

      111 => (Key => "bya"'Access, Value => "びゃ"'Access),
      112 => (Key => "byu"'Access, Value => "びゅ"'Access),
      113 => (Key => "byo"'Access, Value => "びょ"'Access),

      114 => (Key => "pya"'Access, Value => "ぴゃ"'Access),
      115 => (Key => "pyu"'Access, Value => "ぴゅ"'Access),
      116 => (Key => "pyo"'Access, Value => "ぴょ"'Access),

      117 => (Key => "la"'Access,  Value => "ぁ"'Access),
      118 => (Key => "li"'Access,  Value => "ぃ"'Access),
      119 => (Key => "lu"'Access,  Value => "ぅ"'Access),
      120 => (Key => "le"'Access,  Value => "ぇ"'Access),
      121 => (Key => "lo"'Access,  Value => "ぉ"'Access),
      122 => (Key => "xa"'Access,  Value => "ぁ"'Access),
      123 => (Key => "xi"'Access,  Value => "ぃ"'Access),
      124 => (Key => "xu"'Access,  Value => "ぅ"'Access),
      125 => (Key => "xe"'Access,  Value => "ぇ"'Access),
      126 => (Key => "xo"'Access,  Value => "ぉ"'Access),

      127 => (Key => "lya"'Access, Value => "ゃ"'Access),
      128 => (Key => "lyi"'Access, Value => "ぃ"'Access),
      129 => (Key => "lyu"'Access, Value => "ゅ"'Access),
      130 => (Key => "lye"'Access, Value => "ぇ"'Access),
      131 => (Key => "lyo"'Access, Value => "ょ"'Access),
      132 => (Key => "xya"'Access, Value => "ゃ"'Access),
      133 => (Key => "xyi"'Access, Value => "ぃ"'Access),
      134 => (Key => "xyu"'Access, Value => "ゅ"'Access),
      135 => (Key => "xye"'Access, Value => "ぇ"'Access),
      136 => (Key => "xyo"'Access, Value => "ょ"'Access),

      137 => (Key => "ltu"'Access, Value => "っ"'Access),
      138 => (Key => "xtu"'Access, Value => "っ"'Access),
      139 => (Key => "lwa"'Access, Value => "ゎ"'Access),
      140 => (Key => "xwa"'Access, Value => "ゎ"'Access),

      141 => (Key => "va"'Access,  Value => "ゔぁ"'Access),
      142 => (Key => "vi"'Access,  Value => "ゔぃ"'Access),
      143 => (Key => "vu"'Access,  Value => "ゔ"'Access),
      144 => (Key => "ve"'Access,  Value => "ゔぇ"'Access),
      145 => (Key => "vo"'Access,  Value => "ゔぉ"'Access),
      146 => (Key => "vya"'Access, Value => "ゔゃ"'Access),
      147 => (Key => "vyu"'Access, Value => "ゔゅ"'Access),
      148 => (Key => "vyo"'Access, Value => "ゔょ"'Access),

      149 => (Key => "she"'Access, Value => "しぇ"'Access),
      150 => (Key => "je"'Access,  Value => "じぇ"'Access),
      151 => (Key => "che"'Access, Value => "ちぇ"'Access),

      152 => (Key => "tsa"'Access, Value => "つぁ"'Access),
      153 => (Key => "tsi"'Access, Value => "つぃ"'Access),
      154 => (Key => "tse"'Access, Value => "つぇ"'Access),
      155 => (Key => "tso"'Access, Value => "つぉ"'Access),

      156 => (Key => "dya"'Access, Value => "ぢゃ"'Access),
      157 => (Key => "dyu"'Access, Value => "ぢゅ"'Access),
      158 => (Key => "dyo"'Access, Value => "ぢょ"'Access),

      159 => (Key => "dhi"'Access, Value => "でぃ"'Access),
      160 => (Key => "dhu"'Access, Value => "でゅ"'Access),
      161 => (Key => "dha"'Access, Value => "でゃ"'Access),
      162 => (Key => "dhe"'Access, Value => "でぇ"'Access),
      163 => (Key => "dho"'Access, Value => "でょ"'Access),

      164 => (Key => "fa"'Access,  Value => "ふぁ"'Access),
      165 => (Key => "fi"'Access,  Value => "ふぃ"'Access),
      166 => (Key => "fe"'Access,  Value => "ふぇ"'Access),
      167 => (Key => "fo"'Access,  Value => "ふぉ"'Access),
      168 => (Key => "fyu"'Access, Value => "ふゅ"'Access),

      169 => (Key => "kwa"'Access, Value => "くぁ"'Access),
      170 => (Key => "kwi"'Access, Value => "くぃ"'Access),
      171 => (Key => "kwe"'Access, Value => "くぇ"'Access),
      172 => (Key => "kwo"'Access, Value => "くぉ"'Access),
      173 => (Key => "gwa"'Access, Value => "ぐぁ"'Access),
      174 => (Key => "gwi"'Access, Value => "ぐぃ"'Access),
      175 => (Key => "gwe"'Access, Value => "ぐぇ"'Access),
      176 => (Key => "gwo"'Access, Value => "ぐぉ"'Access),

      177 => (Key => "ye"'Access,  Value => "いぇ"'Access),
      178 => (Key => "wi"'Access,  Value => "うぃ"'Access),
      179 => (Key => "we"'Access,  Value => "うぇ"'Access),

      180 => (Key => "nn"'Access,  Value => "ん"'Access),

      181 => (Key => ","'Access,   Value => "、"'Access),
      182 => (Key => "."'Access,   Value => "。"'Access),
      183 => (Key => "/"'Access,   Value => "/"'Access),
      184 => (Key => "("'Access,   Value => "("'Access),
      185 => (Key => ")"'Access,   Value => ")"'Access),
      186 => (Key => "@"'Access,   Value => "@"'Access),
      187 => (Key => "!"'Access,   Value => "!"'Access),
      188 => (Key => "?"'Access,   Value => "?"'Access),
      189 => (Key => "-"'Access,   Value => "-"'Access),
      190 => (Key => "#"'Access,   Value => "#"'Access),
      191 => (Key => "\"'Access,  Value => "＼"'Access),
      192 => (Key => "+"'Access,   Value => "+"'Access),
      193 => (Key => ";"'Access,   Value => ";"'Access),
      194 => (Key => ":"'Access,   Value => ":"'Access),
      195 => (Key => "_"'Access,   Value => "_"'Access),
      196 => (Key => "%"'Access,   Value => "%"'Access),
      197 => (Key => "$"'Access,   Value => "$"'Access),
      198 => (Key => "&"'Access,   Value => "&"'Access),
      199 => (Key => "'"'Access,   Value => "'"'Access)
   );

   function To_Lower (C : Character) return Character is
   begin
      if C in 'A' .. 'Z' then
         return Character'Val
           (Character'Pos (C) - Character'Pos ('A') + Character'Pos ('a'));
      end if;
      return C;
   end To_Lower;

   function To_Lower (S : String) return String is
      Result : String (1 .. S'Length);
   begin
      for I in S'Range loop
         Result (I - S'First + 1) := To_Lower (S (I));
      end loop;
      return Result;
   end To_Lower;

   function Find (Chunk : String) return String is
      Lower : constant String := To_Lower (Chunk);
   begin
      if Chunk'Length = 0 then
         return "";
      end if;

      for E of Map loop
         if E.Key.all = Lower then
            return E.Value.all;
         end if;
      end loop;

      return "";
   end Find;

end RomajiMap;
