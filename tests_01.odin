package test

import "core:fmt"
print :: fmt.println

main :: proc() {
    print(longest_consecutive("zaaabbbaaa"))
    print(longest_consecutive("aabbbbcczzzzz"))
    print(longest_consecutive(""))
    print(longest_consecutive("a"))
    print(longest_consecutive("abcde"))
    // OUTPUT:
    // aaa
    // zzzzz

    // a
    // a
}

// simple, 'first way I thought of' solution
// Average Time in Debug Build:      244 ns
// Average Time in Optimized Build:  30 ns
longest_consecutive :: proc(s: string) -> string {
    if len(s) == 0 { return "" }
    if len(s) == 1 { return s  }
    
    substring_length  := 1
    longest_substring := s[:1]
    max_length := 0
    
    for i in 1 ..< len(s) {
        if s[i] == s[i - 1] {
            substring_length += 1
            if substring_length > max_length {
                max_length  = substring_length
                start_idx  := i - (substring_length - 1)
                end_idx    := start_idx + substring_length
                longest_substring = s[start_idx:end_idx]
            }
        } else {
            substring_length = 1
        }
    }
    return longest_substring
}
