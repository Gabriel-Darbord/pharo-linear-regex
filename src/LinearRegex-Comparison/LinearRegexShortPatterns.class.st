"
I give every short pattern that can be written with some pieces of the syntax, in every order. Random patterns can miss a rare case, such as `a{01}`. I cannot, as long as the pieces are there.

```smalltalk
LinearRegexShortPatterns new do: [ :pattern :texts | Transcript show: pattern; cr ]
```

Most of these patterns cannot be read. `LinearRegexGoComparison` asks Go which ones, and what the others find. One of the texts is the pattern itself: a part that is read as plain characters finds itself there.

The method `families` on the class side has the pieces. Each family is for one part of the syntax.
"
Class {
	#name : 'LinearRegexShortPatterns',
	#superclass : 'Object',
	#category : 'LinearRegex-Comparison',
	#package : 'LinearRegex-Comparison'
}

{ #category : 'accessing' }
LinearRegexShortPatterns class >> families [
	"Each family has how its patterns begin, the pieces, how many of them come after each other at most, and two texts."

	^ {
		  {
			  ''.
			  #( 'a' '{' '}' '0' '1' ',' '?' '(b)' ).
			  5.
			  { 'aa{1}0,b?'. 'a{01}{1,0}a?bb' } }.
		  {
			  ''.
			  #( '[' ']' '^' '-' 'a' 'c' '\' '[:digit:]' '\d' '&' ).
			  5.
			  { 'ab-]^[c1\&'. '[:digit:]a&' } }.
		  {
			  ''.
			  #( '(' ')' '?' ':' 'i' '-' 'P' '<' '>' 'a' '|' 'U' 's' '*' ).
			  4.
			  { 'aA(?:i)<P>-'. 'aa|?s' } }.
		  {
			  '(?'.
			  #( '(' ')' '?' ':' 'i' '-' 'P' '<' '>' 'a' '=' '!' 's' 'n' '_' '1' 'm' 'U' ).
			  4.
			  { 'aA(?:i)<P>-'. 'aa1n' } }.
		  {
			  '\'.
			  #( 'x' '{' '}' '0' '1' '7' '8' 'a' 'Q' 'E' 'p' 'L' '^' '\' 'N' 'u' 'f' 'b' 'z' 'P' 'n' ).
			  3.
			  {
				  ('a0x{1}\Q' , String lf).
				  '18 7bELN' } }.
		  {
			  ''.
			  #( '^' '$' '\b' '\B' '*' '+' '?' '{2}' '{0}' 'a' '(?m)' '|' '\z' '\A' '(' ')' '.' ).
			  4.
			  {
				  ('a' , String lf , 'a aa').
				  (String lf , String lf , ' b') } } }
]

{ #category : 'enumerating' }
LinearRegexShortPatterns >> do: aBlock [
	"Evaluate the block with each pattern and its texts. Two orders of pieces can give the same pattern, which then comes twice."

	self class families do: [ :family |
			self
				extend: family first
				with: family second
				times: family third
				do: [ :pattern | aBlock value: pattern value: (family fourth copyWith: pattern) ] ]
]

{ #category : 'private' }
LinearRegexShortPatterns >> extend: aString with: someStrings times: aNumber do: aBlock [

	aNumber = 0 ifTrue: [ ^ self ].
	someStrings do: [ :each |
			| longer |
			longer := aString , each.
			aBlock value: longer.
			self
				extend: longer
				with: someStrings
				times: aNumber - 1
				do: aBlock ]
]
