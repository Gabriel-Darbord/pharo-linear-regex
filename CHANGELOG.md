# Changelog

## Unreleased

- Match, find, split and replace with regular expressions in the syntax of RE2, in time that grows only in line with the length of the text.
- Groups with and without names, lazy repetition, flags, and `\p{…}` with the categories and scripts of Unicode 18.
- Strings, byte arrays in UTF-8 or byte by byte, and streams.
- `LinearRegexSet` tells which of many patterns match, and reads the text once.
- Limits for the size, the depth and the memory of a pattern that a stranger wrote. An error names the place in the pattern.
- The time to read a pattern grows about in line with its size, for patterns that are written to be slow too.
- `LinearRegexMigration` tells whether a pattern of Pharo's own engine means the same here, and gives a translation.
- Panes for the inspector: a pattern as a tree, a text with its matches in colours, the groups of a match.
- The 1,207 cases of the regex library of Rust as tests, a comparison with the package `regexp` of Go, and measurements beside other engines.
