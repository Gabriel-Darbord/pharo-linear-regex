"
I hold the cases of `testdata/fowler/basic.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustBasicTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic10 [

	self
		check: 'basic/basic10'
		patterns: #( '\]' )
		on: ']'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic100 [

	self
		check: 'basic/basic100'
		patterns: #( 'ab*bc' )
		on: 'abbbbc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic101 [

	self
		check: 'basic/basic101'
		patterns: #( 'ab+bc' )
		on: 'abbc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic102 [

	self
		check: 'basic/basic102'
		patterns: #( 'ab+bc' )
		on: 'abbbbc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic103 [

	self
		check: 'basic/basic103'
		patterns: #( 'ab?bc' )
		on: 'abbc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic104 [

	self
		check: 'basic/basic104'
		patterns: #( 'ab?bc' )
		on: 'abc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic105 [

	self
		check: 'basic/basic105'
		patterns: #( 'ab?c' )
		on: 'abc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic106 [

	self
		check: 'basic/basic106'
		patterns: #( '^abc$' )
		on: 'abc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic107 [

	self
		check: 'basic/basic107'
		patterns: #( '^abc' )
		on: 'abcc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic108 [

	self
		check: 'basic/basic108'
		patterns: #( 'abc$' )
		on: 'aabc'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 1 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic109 [

	self
		check: 'basic/basic109'
		patterns: #( '^' )
		on: 'abc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic110 [

	self
		check: 'basic/basic110'
		patterns: #( '$' )
		on: 'abc'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 3 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic111 [

	self
		check: 'basic/basic111'
		patterns: #( 'a.c' )
		on: 'abc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic112 [

	self
		check: 'basic/basic112'
		patterns: #( 'a.c' )
		on: 'axc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic113 [

	self
		check: 'basic/basic113'
		patterns: #( 'a.*c' )
		on: 'axyzc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic114 [

	self
		check: 'basic/basic114'
		patterns: #( 'a[bc]d' )
		on: 'abd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic115 [

	self
		check: 'basic/basic115'
		patterns: #( 'a[b-d]e' )
		on: 'ace'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic116 [

	self
		check: 'basic/basic116'
		patterns: #( 'a[b-d]' )
		on: 'aac'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 1 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic117 [

	self
		check: 'basic/basic117'
		patterns: #( 'a[-b]' )
		on: 'a-'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic118 [

	self
		check: 'basic/basic118'
		patterns: #( 'a[b-]' )
		on: 'a-'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic119 [

	self
		check: 'basic/basic119'
		patterns: #( 'a]' )
		on: 'a]'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic12 [

	self
		check: 'basic/basic12'
		patterns: #( ']' )
		on: ']'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic120 [

	self
		check: 'basic/basic120'
		patterns: #( 'a[]]b' )
		on: 'a]b'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic121 [

	self
		check: 'basic/basic121'
		patterns: #( 'a[^bc]d' )
		on: 'aed'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic122 [

	self
		check: 'basic/basic122'
		patterns: #( 'a[^-b]c' )
		on: 'adc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic123 [

	self
		check: 'basic/basic123'
		patterns: #( 'a[^]b]c' )
		on: 'adc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic124 [

	self
		check: 'basic/basic124'
		patterns: #( 'ab|cd' )
		on: 'abc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic125 [

	self
		check: 'basic/basic125'
		patterns: #( 'ab|cd' )
		on: 'abcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic126 [

	self
		check: 'basic/basic126'
		patterns: #( 'a\(b' )
		on: 'a(b'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic127 [

	self
		check: 'basic/basic127'
		patterns: #( 'a\(*b' )
		on: 'ab'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic128 [

	self
		check: 'basic/basic128'
		patterns: #( 'a\(*b' )
		on: 'a((b'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic129 [

	self
		check: 'basic/basic129'
		patterns: #( '((a))' )
		on: 'abc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic130 [

	self
		check: 'basic/basic130'
		patterns: #( '(a)b(c)' )
		on: 'abc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) #( 0 1 ) #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic131 [

	self
		check: 'basic/basic131'
		patterns: #( 'a+b+c' )
		on: 'aabbabc'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 4 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic132 [

	self
		check: 'basic/basic132'
		patterns: #( 'a*' )
		on: 'aaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic133 [

	self
		check: 'basic/basic133'
		patterns: #( '(a*)*' )
		on: '-'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic134 [

	self
		check: 'basic/basic134'
		patterns: #( '(a*)+' )
		on: '-'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic135 [

	self
		check: 'basic/basic135'
		patterns: #( '(a*|b)*' )
		on: '-'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic136 [

	self
		check: 'basic/basic136'
		patterns: #( '(a+|b)*' )
		on: 'ab'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic137 [

	self
		check: 'basic/basic137'
		patterns: #( '(a+|b)+' )
		on: 'ab'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic138 [

	self
		check: 'basic/basic138'
		patterns: #( '(a+|b)?' )
		on: 'ab'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic139 [

	self
		check: 'basic/basic139'
		patterns: #( '[^ab]*' )
		on: 'cde'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic140 [

	self
		check: 'basic/basic140'
		patterns: #( '(^)*' )
		on: '-'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic141 [

	self
		check: 'basic/basic141'
		patterns: #( 'a*' )
		on: ''
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic142 [

	self
		check: 'basic/basic142'
		patterns: #( '([abc])*d' )
		on: 'abbbcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 4 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic143 [

	self
		check: 'basic/basic143'
		patterns: #( '([abc])*bcd' )
		on: 'abcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic144 [

	self
		check: 'basic/basic144'
		patterns: #( 'a|b|c|d|e' )
		on: 'e'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic145 [

	self
		check: 'basic/basic145'
		patterns: #( '(a|b|c|d|e)f' )
		on: 'ef'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic146 [

	self
		check: 'basic/basic146'
		patterns: #( '((a*|b))*' )
		on: '-'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) #( 0 0 ) #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic147 [

	self
		check: 'basic/basic147'
		patterns: #( 'abcd*efg' )
		on: 'abcdefg'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic148 [

	self
		check: 'basic/basic148'
		patterns: #( 'ab*' )
		on: 'xabyabbbz'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 1 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic149 [

	self
		check: 'basic/basic149'
		patterns: #( 'ab*' )
		on: 'xayabbbz'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic15 [

	self
		check: 'basic/basic15'
		patterns: #( '^a' )
		on: 'ax'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic150 [

	self
		check: 'basic/basic150'
		patterns: #( '(ab|cd)e' )
		on: 'abcde'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 2 5 ) #( 2 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic151 [

	self
		check: 'basic/basic151'
		patterns: #( '[abhgefdc]ij' )
		on: 'hij'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic152 [

	self
		check: 'basic/basic152'
		patterns: #( '(a|b)c*d' )
		on: 'abcd'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 1 4 ) #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic153 [

	self
		check: 'basic/basic153'
		patterns: #( '(ab|ab*)bc' )
		on: 'abc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic154 [

	self
		check: 'basic/basic154'
		patterns: #( 'a([bc]*)c*' )
		on: 'abc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) #( 1 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic155 [

	self
		check: 'basic/basic155'
		patterns: #( 'a([bc]*)(c*d)' )
		on: 'abcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 1 3 ) #( 3 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic156 [

	self
		check: 'basic/basic156'
		patterns: #( 'a([bc]+)(c*d)' )
		on: 'abcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 1 3 ) #( 3 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic157 [

	self
		check: 'basic/basic157'
		patterns: #( 'a([bc]*)(c+d)' )
		on: 'abcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 1 2 ) #( 2 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic158 [

	self
		check: 'basic/basic158'
		patterns: #( 'a[bcd]*dcdcde' )
		on: 'adcdcde'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic159 [

	self
		check: 'basic/basic159'
		patterns: #( '(ab|a)b*c' )
		on: 'abc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic16 [

	self
		check: 'basic/basic16'
		patterns: #( '\^a' )
		on: 'a^a'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 1 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic160 [

	self
		check: 'basic/basic160'
		patterns: #( '((a)(b)c)(d)' )
		on: 'abcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 0 3 ) #( 0 1 ) #( 1 2 ) #( 3 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic161 [

	self
		check: 'basic/basic161'
		patterns: #( '[A-Za-z_][A-Za-z0-9_]*' )
		on: 'alpha'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic162 [

	self
		check: 'basic/basic162'
		patterns: #( '^a(bc+|b[eh])g|.h$' )
		on: 'abh'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 1 3 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic163 [

	self
		check: 'basic/basic163'
		patterns: #( '(bc+d$|ef*g.|h?i(j|k))' )
		on: 'effgz'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 5 ) #( 0 5 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic164 [

	self
		check: 'basic/basic164'
		patterns: #( '(bc+d$|ef*g.|h?i(j|k))' )
		on: 'ij'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 2 ) #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic165 [

	self
		check: 'basic/basic165'
		patterns: #( '(bc+d$|ef*g.|h?i(j|k))' )
		on: 'reffgz'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 1 6 ) #( 1 6 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic166 [

	self
		check: 'basic/basic166'
		patterns: #( '(((((((((a)))))))))' )
		on: 'a'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) #( 0 1 ) #( 0 1 ) #( 0 1 ) #( 0 1 ) #( 0 1 ) #( 0 1 ) #( 0 1 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic167 [

	self
		check: 'basic/basic167'
		patterns: #( 'multiple words' )
		on: 'multiple words yeah'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 14 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic168 [

	self
		check: 'basic/basic168'
		patterns: #( '(.*)c(.*)' )
		on: 'abcde'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 5 ) #( 0 2 ) #( 3 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic169 [

	self
		check: 'basic/basic169'
		patterns: #( 'abcd' )
		on: 'abcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic17 [

	self
		check: 'basic/basic17'
		patterns: #( 'a\^' )
		on: 'a^'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic170 [

	self
		check: 'basic/basic170'
		patterns: #( 'a(bc)d' )
		on: 'abcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 1 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic171 [

	self
		check: 'basic/basic171'
		patterns: #( 'a[\x01-\x03]?c' )
		on: #[97 2 99]
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic172 [

	self
		check: 'basic/basic172'
		patterns: #( 'M[ou]''?am+[ae]r .*([AEae]l[- ])?[GKQ]h?[aeu]+([dtz][dhz]?)+af[iy]' )
		on: 'Muammar Qaddafi'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 15 ) nil #( 10 12 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic173 [

	self
		check: 'basic/basic173'
		patterns: #( 'M[ou]''?am+[ae]r .*([AEae]l[- ])?[GKQ]h?[aeu]+([dtz][dhz]?)+af[iy]' )
		on: 'Mo''ammar Gadhafi'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 16 ) nil #( 11 13 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic174 [

	self
		check: 'basic/basic174'
		patterns: #( 'M[ou]''?am+[ae]r .*([AEae]l[- ])?[GKQ]h?[aeu]+([dtz][dhz]?)+af[iy]' )
		on: 'Muammar Kaddafi'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 15 ) nil #( 10 12 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic175 [

	self
		check: 'basic/basic175'
		patterns: #( 'M[ou]''?am+[ae]r .*([AEae]l[- ])?[GKQ]h?[aeu]+([dtz][dhz]?)+af[iy]' )
		on: 'Muammar Qadhafi'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 15 ) nil #( 10 12 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic176 [

	self
		check: 'basic/basic176'
		patterns: #( 'M[ou]''?am+[ae]r .*([AEae]l[- ])?[GKQ]h?[aeu]+([dtz][dhz]?)+af[iy]' )
		on: 'Muammar Gadafi'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 14 ) nil #( 10 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic177 [

	self
		check: 'basic/basic177'
		patterns: #( 'M[ou]''?am+[ae]r .*([AEae]l[- ])?[GKQ]h?[aeu]+([dtz][dhz]?)+af[iy]' )
		on: 'Mu''ammar Qadafi'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 15 ) nil #( 11 12 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic178 [

	self
		check: 'basic/basic178'
		patterns: #( 'M[ou]''?am+[ae]r .*([AEae]l[- ])?[GKQ]h?[aeu]+([dtz][dhz]?)+af[iy]' )
		on: 'Moamar Gaddafi'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 14 ) nil #( 9 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic179 [

	self
		check: 'basic/basic179'
		patterns: #( 'M[ou]''?am+[ae]r .*([AEae]l[- ])?[GKQ]h?[aeu]+([dtz][dhz]?)+af[iy]' )
		on: 'Mu''ammar Qadhdhafi'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 18 ) nil #( 13 15 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic18 [

	self
		check: 'basic/basic18'
		patterns: #( 'a$' )
		on: 'aa'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic180 [

	self
		check: 'basic/basic180'
		patterns: #( 'M[ou]''?am+[ae]r .*([AEae]l[- ])?[GKQ]h?[aeu]+([dtz][dhz]?)+af[iy]' )
		on: 'Muammar Khaddafi'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 16 ) nil #( 11 13 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic181 [

	self
		check: 'basic/basic181'
		patterns: #( 'M[ou]''?am+[ae]r .*([AEae]l[- ])?[GKQ]h?[aeu]+([dtz][dhz]?)+af[iy]' )
		on: 'Muammar Ghaddafy'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 16 ) nil #( 11 13 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic182 [

	self
		check: 'basic/basic182'
		patterns: #( 'M[ou]''?am+[ae]r .*([AEae]l[- ])?[GKQ]h?[aeu]+([dtz][dhz]?)+af[iy]' )
		on: 'Muammar Ghadafi'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 15 ) nil #( 11 12 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic183 [

	self
		check: 'basic/basic183'
		patterns: #( 'M[ou]''?am+[ae]r .*([AEae]l[- ])?[GKQ]h?[aeu]+([dtz][dhz]?)+af[iy]' )
		on: 'Muammar Ghaddafi'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 16 ) nil #( 11 13 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic184 [

	self
		check: 'basic/basic184'
		patterns: #( 'M[ou]''?am+[ae]r .*([AEae]l[- ])?[GKQ]h?[aeu]+([dtz][dhz]?)+af[iy]' )
		on: 'Muamar Kaddafi'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 14 ) nil #( 9 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic185 [

	self
		check: 'basic/basic185'
		patterns: #( 'M[ou]''?am+[ae]r .*([AEae]l[- ])?[GKQ]h?[aeu]+([dtz][dhz]?)+af[iy]' )
		on: 'Muammar Quathafi'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 16 ) nil #( 11 13 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic186 [

	self
		check: 'basic/basic186'
		patterns: #( 'M[ou]''?am+[ae]r .*([AEae]l[- ])?[GKQ]h?[aeu]+([dtz][dhz]?)+af[iy]' )
		on: 'Muammar Gheddafi'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 16 ) nil #( 11 13 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic187 [

	self
		check: 'basic/basic187'
		patterns: #( 'M[ou]''?am+[ae]r .*([AEae]l[- ])?[GKQ]h?[aeu]+([dtz][dhz]?)+af[iy]' )
		on: 'Moammar Khadafy'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 15 ) nil #( 11 12 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic188 [

	self
		check: 'basic/basic188'
		patterns: #( 'M[ou]''?am+[ae]r .*([AEae]l[- ])?[GKQ]h?[aeu]+([dtz][dhz]?)+af[iy]' )
		on: 'Moammar Qudhafi'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 15 ) nil #( 10 12 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic189 [

	self
		check: 'basic/basic189'
		patterns: #( 'a+(b|c)*d+' )
		on: 'aabcdd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) #( 3 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic19 [

	self
		check: 'basic/basic19'
		patterns: #( 'a\$' )
		on: 'a$'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic190 [

	self
		check: 'basic/basic190'
		patterns: #( '^.+$' )
		on: 'vivi'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic191 [

	self
		check: 'basic/basic191'
		patterns: #( '^(.+)$' )
		on: 'vivi'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic192 [

	self
		check: 'basic/basic192'
		patterns: #( '^([^!.]+).att.com!(.+)$' )
		on: 'gryphon.att.com!eby'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 19 ) #( 0 7 ) #( 16 19 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic193 [

	self
		check: 'basic/basic193'
		patterns: #( '^([^!]+!)?([^!]+)$' )
		on: 'bas'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) nil #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic194 [

	self
		check: 'basic/basic194'
		patterns: #( '^([^!]+!)?([^!]+)$' )
		on: 'bar!bas'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 7 ) #( 0 4 ) #( 4 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic195 [

	self
		check: 'basic/basic195'
		patterns: #( '^([^!]+!)?([^!]+)$' )
		on: 'foo!bas'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 7 ) #( 0 4 ) #( 4 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic196 [

	self
		check: 'basic/basic196'
		patterns: #( '^.+!([^!]+!)([^!]+)$' )
		on: 'foo!bar!bas'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 11 ) #( 4 8 ) #( 8 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic197 [

	self
		check: 'basic/basic197'
		patterns: #( '((foo)|(bar))!bas' )
		on: 'bar!bas'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 7 ) #( 0 3 ) nil #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic198 [

	self
		check: 'basic/basic198'
		patterns: #( '((foo)|(bar))!bas' )
		on: 'foo!bar!bas'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 4 11 ) #( 4 7 ) nil #( 4 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic199 [

	self
		check: 'basic/basic199'
		patterns: #( '((foo)|(bar))!bas' )
		on: 'foo!bas'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 7 ) #( 0 3 ) #( 0 3 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic20 [

	self
		check: 'basic/basic20'
		patterns: #( '^$' )
		on: ''
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic200 [

	self
		check: 'basic/basic200'
		patterns: #( '((foo)|bar)!bas' )
		on: 'bar!bas'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 7 ) #( 0 3 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic201 [

	self
		check: 'basic/basic201'
		patterns: #( '((foo)|bar)!bas' )
		on: 'foo!bar!bas'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 4 11 ) #( 4 7 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic202 [

	self
		check: 'basic/basic202'
		patterns: #( '((foo)|bar)!bas' )
		on: 'foo!bas'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 7 ) #( 0 3 ) #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic203 [

	self
		check: 'basic/basic203'
		patterns: #( '(foo|(bar))!bas' )
		on: 'bar!bas'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 7 ) #( 0 3 ) #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic204 [

	self
		check: 'basic/basic204'
		patterns: #( '(foo|(bar))!bas' )
		on: 'foo!bar!bas'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 4 11 ) #( 4 7 ) #( 4 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic205 [

	self
		check: 'basic/basic205'
		patterns: #( '(foo|(bar))!bas' )
		on: 'foo!bas'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 7 ) #( 0 3 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic206 [

	self
		check: 'basic/basic206'
		patterns: #( '(foo|bar)!bas' )
		on: 'bar!bas'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 7 ) #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic207 [

	self
		check: 'basic/basic207'
		patterns: #( '(foo|bar)!bas' )
		on: 'foo!bar!bas'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 4 11 ) #( 4 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic208 [

	self
		check: 'basic/basic208'
		patterns: #( '(foo|bar)!bas' )
		on: 'foo!bas'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 7 ) #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic209 [

	self
		check: 'basic/basic209'
		patterns: #( '^(([^!]+!)?([^!]+)|.+!([^!]+!)([^!]+))$' )
		on: 'foo!bar!bas'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 11 ) #( 0 11 ) nil nil #( 4 8 ) #( 8 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic21 [

	self
		check: 'basic/basic21'
		patterns: #( '$^' )
		on: ''
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic210 [

	self
		check: 'basic/basic210'
		patterns: #( '^([^!]+!)?([^!]+)$|^.+!([^!]+!)([^!]+)$' )
		on: 'bas'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) nil #( 0 3 ) nil nil ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic211 [

	self
		check: 'basic/basic211'
		patterns: #( '^([^!]+!)?([^!]+)$|^.+!([^!]+!)([^!]+)$' )
		on: 'bar!bas'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 7 ) #( 0 4 ) #( 4 7 ) nil nil ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic212 [

	self
		check: 'basic/basic212'
		patterns: #( '^([^!]+!)?([^!]+)$|^.+!([^!]+!)([^!]+)$' )
		on: 'foo!bar!bas'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 11 ) nil nil #( 4 8 ) #( 8 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic213 [

	self
		check: 'basic/basic213'
		patterns: #( '^([^!]+!)?([^!]+)$|^.+!([^!]+!)([^!]+)$' )
		on: 'foo!bas'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 7 ) #( 0 4 ) #( 4 7 ) nil nil ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic214 [

	self
		check: 'basic/basic214'
		patterns: #( '^(([^!]+!)?([^!]+)|.+!([^!]+!)([^!]+))$' )
		on: 'bas'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) #( 0 3 ) nil #( 0 3 ) nil nil ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic215 [

	self
		check: 'basic/basic215'
		patterns: #( '^(([^!]+!)?([^!]+)|.+!([^!]+!)([^!]+))$' )
		on: 'bar!bas'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 7 ) #( 0 7 ) #( 0 4 ) #( 4 7 ) nil nil ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic216 [

	self
		check: 'basic/basic216'
		patterns: #( '^(([^!]+!)?([^!]+)|.+!([^!]+!)([^!]+))$' )
		on: 'foo!bar!bas'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 11 ) #( 0 11 ) nil nil #( 4 8 ) #( 8 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic217 [

	self
		check: 'basic/basic217'
		patterns: #( '^(([^!]+!)?([^!]+)|.+!([^!]+!)([^!]+))$' )
		on: 'foo!bas'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 7 ) #( 0 7 ) #( 0 4 ) #( 4 7 ) nil nil ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic218 [

	self
		check: 'basic/basic218'
		patterns: #( '.*(/XXX).*' )
		on: '/XXX'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic219 [

	self
		check: 'basic/basic219'
		patterns: #( '.*(\\XXX).*' )
		on: '\XXX'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic22 [

	self
		check: 'basic/basic22'
		patterns: #( 'a($)' )
		on: 'aa'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 1 2 ) #( 2 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic220 [

	self
		check: 'basic/basic220'
		patterns: #( '\\XXX' )
		on: '\XXX'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic221 [

	self
		check: 'basic/basic221'
		patterns: #( '.*(/000).*' )
		on: '/000'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic222 [

	self
		check: 'basic/basic222'
		patterns: #( '.*(\\000).*' )
		on: '\000'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic223 [

	self
		check: 'basic/basic223'
		patterns: #( '\\000' )
		on: '\000'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic23 [

	self
		check: 'basic/basic23'
		patterns: #( 'a*(^a)' )
		on: 'aa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic24 [

	self
		check: 'basic/basic24'
		patterns: #( '(..)*(...)*' )
		on: 'a'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) nil nil ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic25 [

	self
		check: 'basic/basic25'
		patterns: #( '(..)*(...)*' )
		on: 'abcd'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 2 4 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic26 [

	self
		check: 'basic/basic26'
		patterns: #( '(ab|a)(bc|c)' )
		on: 'abc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) #( 0 2 ) #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic27 [

	self
		check: 'basic/basic27'
		patterns: #( '(ab)c|abc' )
		on: 'abc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic28 [

	self
		check: 'basic/basic28'
		patterns: #( 'a{0}b' )
		on: 'ab'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic29 [

	self
		check: 'basic/basic29'
		patterns: #( '(a*)(b?)(b+)b{3}' )
		on: 'aaabbbbbbb'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 10 ) #( 0 3 ) #( 3 4 ) #( 4 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic3 [

	self
		check: 'basic/basic3'
		patterns: #( 'abracadabra$' )
		on: 'abracadabracadabra'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 7 18 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic30 [

	self
		check: 'basic/basic30'
		patterns: #( '(a*)(b{0,1})(b{1,})b{3}' )
		on: 'aaabbbbbbb'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 10 ) #( 0 3 ) #( 3 4 ) #( 4 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic32 [

	self
		check: 'basic/basic32'
		patterns: #( '((a|a)|a)' )
		on: 'a'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic33 [

	self
		check: 'basic/basic33'
		patterns: #( '(a*)(a|aa)' )
		on: 'aaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 0 3 ) #( 3 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic34 [

	self
		check: 'basic/basic34'
		patterns: #( 'a*(a.|aa)' )
		on: 'aaaa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 2 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic35 [

	self
		check: 'basic/basic35'
		patterns: #( 'a(b)|c(d)|a(e)f' )
		on: 'aef'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) nil nil #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic36 [

	self
		check: 'basic/basic36'
		patterns: #( '(a|b)?.*' )
		on: 'b'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic37 [

	self
		check: 'basic/basic37'
		patterns: #( '(a|b)c|a(b|c)' )
		on: 'ac'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 1 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic38 [

	self
		check: 'basic/basic38'
		patterns: #( '(a|b)c|a(b|c)' )
		on: 'ab'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) nil #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic39 [

	self
		check: 'basic/basic39'
		patterns: #( '(a|b)*c|(a|ab)*c' )
		on: 'abc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) #( 1 2 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic4 [

	self
		check: 'basic/basic4'
		patterns: #( 'a...b' )
		on: 'abababbb'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 2 7 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic40 [

	self
		check: 'basic/basic40'
		patterns: #( '(a|b)*c|(a|ab)*c' )
		on: 'xc'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 1 2 ) nil nil ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic41 [

	self
		check: 'basic/basic41'
		patterns: #( '(.a|.b).*|.*(.a|.b)' )
		on: 'xa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 2 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic42 [

	self
		check: 'basic/basic42'
		patterns: #( 'a?(ab|ba)ab' )
		on: 'abab'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic43 [

	self
		check: 'basic/basic43'
		patterns: #( 'a?(ac{0}b|ba)ab' )
		on: 'abab'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic44 [

	self
		check: 'basic/basic44'
		patterns: #( 'ab|abab' )
		on: 'abbabab'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic45 [

	self
		check: 'basic/basic45'
		patterns: #( 'aba|bab|bba' )
		on: 'baaabbbaba'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 5 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic46 [

	self
		check: 'basic/basic46'
		patterns: #( 'aba|bab' )
		on: 'baaabbbaba'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 6 9 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic47 [

	self
		check: 'basic/basic47'
		patterns: #( '(aa|aaa)*|(a|aaaaa)' )
		on: 'aa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 2 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic48 [

	self
		check: 'basic/basic48'
		patterns: #( '(a.|.a.)*|(a|.a...)' )
		on: 'aa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 0 2 ) nil ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic49 [

	self
		check: 'basic/basic49'
		patterns: #( 'ab|a' )
		on: 'xabc'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 1 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic5 [

	self
		check: 'basic/basic5'
		patterns: #( 'XXXXXX' )
		on: '..XXXXXX'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 2 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic50 [

	self
		check: 'basic/basic50'
		patterns: #( 'ab|a' )
		on: 'xxabc'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 2 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic51 [

	self
		check: 'basic/basic51'
		patterns: #( '(Ab|cD)*' )
		on: 'aBcD'
		options: #( #anchored true #'case-insensitive' true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) #( 2 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic52 [

	self
		check: 'basic/basic52'
		patterns: #( '[^-]' )
		on: '--a'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic53 [

	self
		check: 'basic/basic53'
		patterns: #( '[a-]*' )
		on: '--a'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic54 [

	self
		check: 'basic/basic54'
		patterns: #( '[a-m-]*' )
		on: '--amoma--'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic55 [

	self
		check: 'basic/basic55'
		patterns: #( ':::1:::0:|:::1:1:0:' )
		on: ':::0:::1:::1:::0:'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 8 17 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic56 [

	self
		check: 'basic/basic56'
		patterns: #( ':::1:::0:|:::1:1:1:' )
		on: ':::0:::1:::1:::0:'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 8 17 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic57 [

	self
		check: 'basic/basic57'
		patterns: #( '[[:upper:]]' )
		on: 'A'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic58 [

	self
		check: 'basic/basic58'
		patterns: #( '[[:lower:]]+' )
		on: '`az{'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 1 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic59 [

	self
		check: 'basic/basic59'
		patterns: #( '[[:upper:]]+' )
		on: '@AZ['
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 1 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic6 [

	self
		check: 'basic/basic6'
		patterns: #( '\)' )
		on: '()'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic65 [

	self
		check: 'basic/basic65'
		patterns: #( '\n' )
		on: #[10]
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic66 [

	self
		check: 'basic/basic66'
		patterns: #( '\n' )
		on: #[10]
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic67 [

	self
		check: 'basic/basic67'
		patterns: #( '[^a]' )
		on: #[10]
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic68 [

	self
		check: 'basic/basic68'
		patterns: #( '\na' )
		on: #[10 97]
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic69 [

	self
		check: 'basic/basic69'
		patterns: #( '(a)(b)(c)' )
		on: 'abc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) #( 0 1 ) #( 1 2 ) #( 2 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic7 [

	self
		check: 'basic/basic7'
		patterns: #( 'a]' )
		on: 'a]a'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic70 [

	self
		check: 'basic/basic70'
		patterns: #( 'xxx' )
		on: 'xxx'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic72 [

	self
		check: 'basic/basic72'
		patterns: #( '(?:^|[ (,;])(?:(?:(?:[Ff]eb[^ ]* *|0*2/|\* */?)0*[6-7]))(?:[^0-9]|$)' )
		on: 'feb 6,'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 6 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic74 [

	self
		check: 'basic/basic74'
		patterns: #( '(?:^|[ (,;])(?:(?:(?:[Ff]eb[^ ]* *|0*2/|\* */?)0*[6-7]))(?:[^0-9]|$)' )
		on: '2/7'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic76 [

	self
		check: 'basic/basic76'
		patterns: #( '(?:^|[ (,;])(?:(?:(?:[Ff]eb[^ ]* *|0*2/|\* */?)0*[6-7]))(?:[^0-9]|$)' )
		on: 'feb 1,Feb 6'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 5 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic78 [

	self
		check: 'basic/basic78'
		patterns: #( '(((?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:x))))))))))))))))))))))))))))))' )
		on: 'x'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) #( 0 1 ) #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic80 [

	self
		check: 'basic/basic80'
		patterns: #( '(((?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:(?:x))))))))))))))))))))))))))))))*' )
		on: 'xx'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) #( 1 2 ) #( 1 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic81 [

	self
		check: 'basic/basic81'
		patterns: #( 'a?(ab|ba)*' )
		on: 'ababababababababababababababababababababababababababababababababababababababababa'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 81 ) #( 79 81 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic82 [

	self
		check: 'basic/basic82'
		patterns: #( 'abaa|abbaa|abbbaa|abbbbaa' )
		on: 'ababbabbbabbbabbbbabbbbaa'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 18 25 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic83 [

	self
		check: 'basic/basic83'
		patterns: #( 'abaa|abbaa|abbbaa|abbbbaa' )
		on: 'ababbabbbabbbabbbbabaa'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 18 22 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic84 [

	self
		check: 'basic/basic84'
		patterns: #( 'aaac|aabc|abac|abbc|baac|babc|bbac|bbbc' )
		on: 'baaabbbabac'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 7 11 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic86 [

	self
		check: 'basic/basic86'
		patterns: #( '.*' )
		on: #[1 127]
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic87 [

	self
		check: 'basic/basic87'
		patterns: #( 'aaaa|bbbb|cccc|ddddd|eeeeee|fffffff|gggg|hhhh|iiiii|jjjjj|kkkkk|llll' )
		on: 'XaaaXbbbXcccXdddXeeeXfffXgggXhhhXiiiXjjjXkkkXlllXcbaXaaaa'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 53 57 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic89 [

	self
		check: 'basic/basic89'
		patterns: #( 'a*a*a*a*a*b' )
		on: 'aaaaaaaaab'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 10 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic9 [

	self
		check: 'basic/basic9'
		patterns: #( '\}' )
		on: '}'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic90 [

	self
		check: 'basic/basic90'
		patterns: #( '^' )
		on: ''
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic91 [

	self
		check: 'basic/basic91'
		patterns: #( '$' )
		on: ''
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic92 [

	self
		check: 'basic/basic92'
		patterns: #( '^$' )
		on: ''
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 0 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic93 [

	self
		check: 'basic/basic93'
		patterns: #( '^a$' )
		on: 'a'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic94 [

	self
		check: 'basic/basic94'
		patterns: #( 'abc' )
		on: 'abc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic95 [

	self
		check: 'basic/basic95'
		patterns: #( 'abc' )
		on: 'xabcy'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 1 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic96 [

	self
		check: 'basic/basic96'
		patterns: #( 'abc' )
		on: 'ababc'
		options: #( #'match-limit' 1 )
		matches: #( #( 0 #( 2 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic97 [

	self
		check: 'basic/basic97'
		patterns: #( 'ab*c' )
		on: 'abc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic98 [

	self
		check: 'basic/basic98'
		patterns: #( 'ab*bc' )
		on: 'abc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustBasicTest >> testBasic99 [

	self
		check: 'basic/basic99'
		patterns: #( 'ab*bc' )
		on: 'abbc'
		options: #( #anchored true #'match-limit' 1 )
		matches: #( #( 0 #( 0 4 ) ) )
]
