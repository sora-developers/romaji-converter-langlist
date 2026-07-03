#include "RomajiConverter.h"
#include "RomajiMap.h"

#include <stdlib.h>
#include <string.h>

#define MAX_CHUNK_LEN 8

static char *duplicate_string(const char *s) {
    size_t len;
    char *out;

    if (s == NULL) {
        return NULL;
    }

    len = strlen(s);
    out = (char *)malloc(len + 1);
    if (out == NULL) {
        return NULL;
    }

    memcpy(out, s, len + 1);
    return out;
}

static int append_to_buffer(char **out, size_t *out_len, size_t *cap, const char *text) {
    size_t text_len;
    size_t needed;
    char *resized;

    text_len = strlen(text);
    needed = *out_len + text_len + 1;

    if (needed > *cap) {
        size_t new_cap = *cap;

        while (new_cap < needed) {
            new_cap *= 2;
        }

        resized = (char *)realloc(*out, new_cap);
        if (resized == NULL) {
            return 0;
        }

        *out = resized;
        *cap = new_cap;
    }

    memcpy(*out + *out_len, text, text_len);
    *out_len += text_len;
    (*out)[*out_len] = '\0';
    return 1;
}

char *RomajiConverter_toHiragana(const char *input) {
    size_t n;
    size_t i;
    size_t out_len;
    size_t cap;
    char *out;

    if (input == NULL) {
        return NULL;
    }

    if (input[0] == '\0') {
        return duplicate_string("");
    }

    n = strlen(input);
    cap = n + 16;
    out_len = 0;
    out = (char *)malloc(cap);
    if (out == NULL) {
        return NULL;
    }
    out[0] = '\0';

    i = 0;
    while (i < n) {
        size_t max = MAX_CHUNK_LEN;
        const char *matched = NULL;
        size_t matched_len = 0;
        size_t len;

        if (n - i < max) {
            max = n - i;
        }

        for (len = max; len >= 1; len--) {
            char chunk[9];

            memcpy(chunk, input + i, len);
            chunk[len] = '\0';

            matched = RomajiMap_find(chunk);
            if (matched != NULL) {
                matched_len = len;
                break;
            }
        }

        if (matched != NULL) {
            if (!append_to_buffer(&out, &out_len, &cap, matched)) {
                free(out);
                return NULL;
            }
            i += matched_len;
        } else {
            char single[2];

            single[0] = input[i];
            single[1] = '\0';

            if (!append_to_buffer(&out, &out_len, &cap, single)) {
                free(out);
                return NULL;
            }
            i++;
        }
    }

    return out;
}
