use crate::romaji_map;

const MAX_CHUNK_LEN: usize = 8;

pub fn to_hiragana(input: &str) -> String {
    if input.is_empty() {
        return input.to_string();
    }

    let n = input.len();
    let mut out = String::with_capacity(n + 16);
    let mut i = 0;

    while i < n {
        let max = MAX_CHUNK_LEN.min(n - i);

        let mut matched: Option<&str> = None;
        let mut matched_len = 0;

        for length in (1..=max).rev() {
            let chunk = &input[i..i + length];

            if let Some(kana) = romaji_map::find(chunk) {
                matched = Some(kana);
                matched_len = length;
                break;
            }
        }

        if matched_len > 0 {
            out.push_str(matched.unwrap());
            i += matched_len;
        } else {
            out.push(input.as_bytes()[i] as char);
            i += 1;
        }
    }

    out
}
