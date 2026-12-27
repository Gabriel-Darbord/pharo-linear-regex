"
I hold the cases of `testdata/unicode.toml` from the regex library of Rust.

`LinearRegexRustTestGenerator` made my methods, so do not change them by hand. `LinearRegexRustTest` says where they come from, and what a case is.
"
Class {
	#name : 'LinearRegexRustUnicodeTest',
	#superclass : 'LinearRegexRustTest',
	#category : 'LinearRegex-Tests-Rust-Tests',
	#package : 'LinearRegex-Tests-Rust',
	#tag : 'Tests'
}

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClass1 [

	self
		check: 'unicode/class1'
		patterns: #( '[☃Ⅰ]+' )
		on: '☃'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClass10 [

	self
		check: 'unicode/class10'
		patterns: #( '\p{Ll}+' )
		on: 'ΛΘΓΔα'
		options: #( )
		matches: #( #( 0 #( 8 10 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClass2 [

	self
		check: 'unicode/class2'
		patterns: #( '\pN' )
		on: 'Ⅰ'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClass3 [

	self
		check: 'unicode/class3'
		patterns: #( '\pN+' )
		on: 'Ⅰ1Ⅱ2'
		options: #( )
		matches: #( #( 0 #( 0 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClass4 [

	self
		check: 'unicode/class4'
		patterns: #( '\PN+' )
		on: 'abⅠ'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClass5 [

	self
		check: 'unicode/class5'
		patterns: #( '[\PN]+' )
		on: 'abⅠ'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClass6 [

	self
		check: 'unicode/class6'
		patterns: #( '[^\PN]+' )
		on: 'abⅠ'
		options: #( )
		matches: #( #( 0 #( 2 5 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClass7 [

	self
		check: 'unicode/class7'
		patterns: #( '\p{Lu}+' )
		on: 'ΛΘΓΔα'
		options: #( )
		matches: #( #( 0 #( 0 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClass8 [

	self
		check: 'unicode/class8'
		patterns: #( '\p{Lu}+' )
		on: 'ΛΘΓΔα'
		options: #( #'case-insensitive' true )
		matches: #( #( 0 #( 0 10 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClass9 [

	self
		check: 'unicode/class9'
		patterns: #( '\pL+' )
		on: 'ΛΘΓΔα'
		options: #( )
		matches: #( #( 0 #( 0 10 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassEmoji1 [

	self
		check: 'unicode/class-emoji1'
		patterns: #( '\p{Emoji}' )
		on: '⏩'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassEmoji2 [

	self
		check: 'unicode/class-emoji2'
		patterns: #( '\p{emoji}' )
		on: '🈚'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassEmoji3 [

	self
		check: 'unicode/class-emoji3'
		patterns: #( '\p{extendedpictographic}' )
		on: '🩮'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassEmoji4 [

	self
		check: 'unicode/class-emoji4'
		patterns: #( '\p{extendedpictographic}' )
		on: '🿽'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGcb1 [

	self
		check: 'unicode/class-gcb1'
		patterns: #( '\p{grapheme_cluster_break=prepend}' )
		on: '𑵆'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGcb2 [

	self
		check: 'unicode/class-gcb2'
		patterns: #( '\p{gcb=regional_indicator}' )
		on: '🇦'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGcb3 [

	self
		check: 'unicode/class-gcb3'
		patterns: #( '\p{gcb=ri}' )
		on: '🇧'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGcb4 [

	self
		check: 'unicode/class-gcb4'
		patterns: #( '\p{regionalindicator}' )
		on: '🇿'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGcb5 [

	self
		check: 'unicode/class-gcb5'
		patterns: #( '\p{gcb=lvt}' )
		on: '즉'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGcb6 [

	self
		check: 'unicode/class-gcb6'
		patterns: #( '\p{gcb=zwj}' )
		on: '‍'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat1 [

	self
		check: 'unicode/class-gencat1'
		patterns: #( '\p{Cased_Letter}' )
		on: 'Ａ'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat10 [

	self
		check: 'unicode/class-gencat10'
		patterns: #( '\p{Format}' )
		on: '󠁿'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat11 [

	self
		check: 'unicode/class-gencat11'
		patterns: #( '\p{Initial_Punctuation}' )
		on: '⸜'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat12 [

	self
		check: 'unicode/class-gencat12'
		patterns: #( '\p{Letter}' )
		on: 'Έ'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat13 [

	self
		check: 'unicode/class-gencat13'
		patterns: #( '\p{Letter_Number}' )
		on: 'ↂ'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat14 [

	self
		check: 'unicode/class-gencat14'
		patterns: #( '\p{Line_Separator}' )
		on: ' '
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat15 [

	self
		check: 'unicode/class-gencat15'
		patterns: #( '\p{Lowercase_Letter}' )
		on: 'ϛ'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat16 [

	self
		check: 'unicode/class-gencat16'
		patterns: #( '\p{Mark}' )
		on: '󠇯'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat17 [

	self
		check: 'unicode/class-gencat17'
		patterns: #( '\p{Math}' )
		on: '⋿'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat18 [

	self
		check: 'unicode/class-gencat18'
		patterns: #( '\p{Modifier_Letter}' )
		on: '𖭃'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat19 [

	self
		check: 'unicode/class-gencat19'
		patterns: #( '\p{Modifier_Symbol}' )
		on: '🏿'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat2 [

	self
		check: 'unicode/class-gencat2'
		patterns: #( '\p{Close_Punctuation}' )
		on: '❯'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat20 [

	self
		check: 'unicode/class-gencat20'
		patterns: #( '\p{Nonspacing_Mark}' )
		on: '𞥊'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat21 [

	self
		check: 'unicode/class-gencat21'
		patterns: #( '\p{Number}' )
		on: '⓿'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat22 [

	self
		check: 'unicode/class-gencat22'
		patterns: #( '\p{Open_Punctuation}' )
		on: '｟'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat23 [

	self
		check: 'unicode/class-gencat23'
		patterns: #( '\p{Other}' )
		on: '௉'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat24 [

	self
		check: 'unicode/class-gencat24'
		patterns: #( '\p{Other_Letter}' )
		on: 'ꓷ'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat25 [

	self
		check: 'unicode/class-gencat25'
		patterns: #( '\p{Other_Number}' )
		on: '㉏'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat26 [

	self
		check: 'unicode/class-gencat26'
		patterns: #( '\p{Other_Punctuation}' )
		on: '𞥞'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat27 [

	self
		check: 'unicode/class-gencat27'
		patterns: #( '\p{Other_Symbol}' )
		on: '⅌'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat28 [

	self
		check: 'unicode/class-gencat28'
		patterns: #( '\p{Paragraph_Separator}' )
		on: ' '
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat29 [

	self
		check: 'unicode/class-gencat29'
		patterns: #( '\p{Private_Use}' )
		on: '􏿽'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat3 [

	self
		check: 'unicode/class-gencat3'
		patterns: #( '\p{Connector_Punctuation}' )
		on: '⁀'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat30 [

	self
		check: 'unicode/class-gencat30'
		patterns: #( '\p{Punctuation}' )
		on: '𑁍'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat31 [

	self
		check: 'unicode/class-gencat31'
		patterns: #( '\p{Separator}' )
		on: '　'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat32 [

	self
		check: 'unicode/class-gencat32'
		patterns: #( '\p{Space_Separator}' )
		on: ' '
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat33 [

	self
		check: 'unicode/class-gencat33'
		patterns: #( '\p{Spacing_Mark}' )
		on: '𖽾'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat34 [

	self
		check: 'unicode/class-gencat34'
		patterns: #( '\p{Symbol}' )
		on: '⯈'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat35 [

	self
		check: 'unicode/class-gencat35'
		patterns: #( '\p{Titlecase_Letter}' )
		on: 'ῼ'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat36 [

	self
		check: 'unicode/class-gencat36'
		patterns: #( '\p{Unassigned}' )
		on: '􏿿'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat37 [

	self
		check: 'unicode/class-gencat37'
		patterns: #( '\p{Uppercase_Letter}' )
		on: 'Ꝋ'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat4 [

	self
		check: 'unicode/class-gencat4'
		patterns: #( '\p{Control}' )
		on: #[194 159]
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat5 [

	self
		check: 'unicode/class-gencat5'
		patterns: #( '\p{Currency_Symbol}' )
		on: '￡'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat6 [

	self
		check: 'unicode/class-gencat6'
		patterns: #( '\p{Dash_Punctuation}' )
		on: '〰'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat7 [

	self
		check: 'unicode/class-gencat7'
		patterns: #( '\p{Decimal_Number}' )
		on: '𑓙'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat8 [

	self
		check: 'unicode/class-gencat8'
		patterns: #( '\p{Enclosing_Mark}' )
		on: '꙲'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassGencat9 [

	self
		check: 'unicode/class-gencat9'
		patterns: #( '\p{Final_Punctuation}' )
		on: '⸡'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassSentenceBreak1 [

	self
		check: 'unicode/class-sentence-break1'
		patterns: #( '\p{sentence_break=Lower}' )
		on: 'ѩ'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassSentenceBreak2 [

	self
		check: 'unicode/class-sentence-break2'
		patterns: #( '\p{sb=lower}' )
		on: 'ѩ'
		options: #( )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassSentenceBreak3 [

	self
		check: 'unicode/class-sentence-break3'
		patterns: #( '\p{sb=Close}' )
		on: '｠'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassSentenceBreak4 [

	self
		check: 'unicode/class-sentence-break4'
		patterns: #( '\p{sb=Close}' )
		on: '🙷'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassSentenceBreak5 [

	self
		check: 'unicode/class-sentence-break5'
		patterns: #( '\p{sb=SContinue}' )
		on: '､'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassWordBreak1 [

	self
		check: 'unicode/class-word-break1'
		patterns: #( '\p{word_break=Hebrew_Letter}' )
		on: 'צּ'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassWordBreak2 [

	self
		check: 'unicode/class-word-break2'
		patterns: #( '\p{wb=hebrewletter}' )
		on: 'צּ'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassWordBreak3 [

	self
		check: 'unicode/class-word-break3'
		patterns: #( '\p{wb=ExtendNumLet}' )
		on: '＿'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassWordBreak4 [

	self
		check: 'unicode/class-word-break4'
		patterns: #( '\p{wb=WSegSpace}' )
		on: '　'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testClassWordBreak5 [

	self
		check: 'unicode/class-word-break5'
		patterns: #( '\p{wb=numeric}' )
		on: '𞥐'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testLiteral1 [

	self
		check: 'unicode/literal1'
		patterns: #( '☃' )
		on: '☃'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testLiteral2 [

	self
		check: 'unicode/literal2'
		patterns: #( '☃+' )
		on: '☃'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testLiteral3 [

	self
		check: 'unicode/literal3'
		patterns: #( '☃+' )
		on: '☃'
		options: #( #'case-insensitive' true )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testLiteral4 [

	self
		check: 'unicode/literal4'
		patterns: #( 'Δ' )
		on: 'δ'
		options: #( #'case-insensitive' true )
		matches: #( #( 0 #( 0 2 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testPerl1 [

	self
		check: 'unicode/perl1'
		patterns: #( '\w+' )
		on: 'dδd'
		options: #( )
		matches: #( #( 0 #( 0 4 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testPerl2 [

	self
		check: 'unicode/perl2'
		patterns: #( '\w+' )
		on: '⥡'
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testPerl3 [

	self
		check: 'unicode/perl3'
		patterns: #( '\W+' )
		on: '⥡'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testPerl4 [

	self
		check: 'unicode/perl4'
		patterns: #( '\d+' )
		on: '1२३9'
		options: #( )
		matches: #( #( 0 #( 0 8 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testPerl5 [

	self
		check: 'unicode/perl5'
		patterns: #( '\d+' )
		on: 'Ⅱ'
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testPerl6 [

	self
		check: 'unicode/perl6'
		patterns: #( '\D+' )
		on: 'Ⅱ'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testPerl7 [

	self
		check: 'unicode/perl7'
		patterns: #( '\s+' )
		on: ' '
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testPerl8 [

	self
		check: 'unicode/perl8'
		patterns: #( '\s+' )
		on: '☃'
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testPerl9 [

	self
		check: 'unicode/perl9'
		patterns: #( '\S+' )
		on: '☃'
		options: #( )
		matches: #( #( 0 #( 0 3 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testWb100 [

	self
		check: 'unicode/wb-100'
		patterns: #( '\d\b' )
		on: '6δ'
		options: #( )
		matches: #( )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testWb200 [

	self
		check: 'unicode/wb-200'
		patterns: #( '\d\b' )
		on: '6 '
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testWb300 [

	self
		check: 'unicode/wb-300'
		patterns: #( '\d\B' )
		on: '6δ'
		options: #( )
		matches: #( #( 0 #( 0 1 ) ) )
]

{ #category : 'tests' }
LinearRegexRustUnicodeTest >> testWb400 [

	self
		check: 'unicode/wb-400'
		patterns: #( '\d\B' )
		on: '6 '
		options: #( )
		matches: #( )
]
