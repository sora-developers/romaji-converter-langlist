package RomajiConverter;

use strict;
use warnings;
use utf8;

use RomajiMap ();

use constant MAX_CHUNK_LEN => 8;

sub to_hiragana {
    my ($input) = @_;

    return $input unless defined $input && length($input) > 0;

    my $n = length($input);
    my $out = '';
    my $i = 0;

    while ($i < $n) {
        my $max = MAX_CHUNK_LEN < $n - $i ? MAX_CHUNK_LEN : $n - $i;

        my $matched;
        my $matched_len = 0;

        for (my $len = $max; $len >= 1; $len--) {
            my $chunk = substr($input, $i, $len);
            my $kana = RomajiMap::find($chunk);

            if (defined $kana) {
                $matched = $kana;
                $matched_len = $len;
                last;
            }
        }

        if (defined $matched) {
            $out .= $matched;
            $i += $matched_len;
        } else {
            $out .= substr($input, $i, 1);
            $i++;
        }
    }

    return $out;
}

1;
