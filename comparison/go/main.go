// Command go answers the random cases of LinearRegexGoComparison with the
// package regexp of Go. It reads one JSON object for each line of its input,
// {"pattern": "a+", "texts": ["baa"]}, and writes one JSON object for each.
package main

import (
	"bufio"
	"encoding/json"
	"fmt"
	"os"
	"regexp"
	"unicode"
)

type question struct {
	Pattern string   `json:"pattern"`
	Texts   []string `json:"texts"`
}

// answer has, for each text, the places of all matches and of their groups,
// counted in bytes from 0, and whether the whole text matches.
type answer struct {
	Error   string    `json:"error,omitempty"`
	Matches [][][]int `json:"matches,omitempty"`
	Whole   []bool    `json:"whole,omitempty"`
}

func solve(q question) answer {
	re, err := regexp.Compile(q.Pattern)
	if err != nil {
		return answer{Error: err.Error()}
	}
	whole, err := regexp.Compile(`\A(?:` + q.Pattern + `)\z`)
	if err != nil {
		// The pattern ends inside of \Q, which took the parenthesis too.
		whole = regexp.MustCompile(`\A(?:` + q.Pattern + `\E)\z`)
	}
	a := answer{}
	for _, text := range q.Texts {
		matches := re.FindAllStringSubmatchIndex(text, -1)
		if matches == nil {
			matches = [][]int{}
		}
		a.Matches = append(a.Matches, matches)
		a.Whole = append(a.Whole, whole.MatchString(text))
	}
	return a
}

func main() {
	fmt.Fprintln(os.Stderr, "Unicode of Go:", unicode.Version)
	in := bufio.NewScanner(os.Stdin)
	in.Buffer(make([]byte, 1<<20), 1<<26)
	out := bufio.NewWriter(os.Stdout)
	defer out.Flush()
	encoder := json.NewEncoder(out)
	encoder.SetEscapeHTML(false)
	for in.Scan() {
		var q question
		if err := json.Unmarshal(in.Bytes(), &q); err != nil {
			panic(err)
		}
		if err := encoder.Encode(solve(q)); err != nil {
			panic(err)
		}
	}
	if err := in.Err(); err != nil {
		panic(err)
	}
}
