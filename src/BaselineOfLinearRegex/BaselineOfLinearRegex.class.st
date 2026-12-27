"
I tell Metacello what to load.

```smalltalk
Metacello new
	baseline: 'LinearRegex';
	repository: 'github://Gabriel-Darbord/pharo-linear-regex:main/src';
	load
```

My groups:

- `Core`: the engine. It needs nothing else.
- `Migration`: the tool that compares a pattern with Pharo's own engine.
- `Inspector`: the panes for the inspector.
- `default`: these three.
- `Tests`: the tests, with those of the regex library of Rust.
- `Comparison`: what compares the engine with Go and with other engines, and runs the examples of the documentation.
- `Generator`: what makes the tables of Unicode and the tests of Rust from their files. It loads pharo-toml.
"
Class {
	#name : 'BaselineOfLinearRegex',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfLinearRegex',
	#package : 'BaselineOfLinearRegex'
}

{ #category : 'baselines' }
BaselineOfLinearRegex >> baseline: spec [

	<baseline>
	spec for: #common do: [
			self
				dependencies: spec;
				packages: spec;
				groups: spec ]
]

{ #category : 'baselines' }
BaselineOfLinearRegex >> dependencies: spec [

	spec baseline: 'TOML' with: [
			spec
				repository: 'github://Gabriel-Darbord/pharo-toml:main/src';
				loads: 'default' ]
]

{ #category : 'baselines' }
BaselineOfLinearRegex >> groups: spec [

	spec
		group: 'Core' with: #( 'LinearRegex' );
		group: 'Migration' with: #( 'LinearRegex-Migration' );
		group: 'Inspector' with: #( 'LinearRegex-Inspector' );
		group: 'default' with: #( 'Core' 'Migration' 'Inspector' );
		group: 'Tests' with: #( 'default' 'LinearRegex-Tests' 'LinearRegex-Tests-Rust' );
		group: 'Comparison' with: #( 'default' 'LinearRegex-Comparison' );
		group: 'Generator' with: #( 'LinearRegex-Generator' )
]

{ #category : 'baselines' }
BaselineOfLinearRegex >> packages: spec [

	spec
		package: 'LinearRegex';
		package: 'LinearRegex-Migration' with: [ spec requires: #( 'LinearRegex' ) ];
		package: 'LinearRegex-Inspector' with: [ spec requires: #( 'LinearRegex' 'LinearRegex-Migration' ) ];
		package: 'LinearRegex-Tests' with: [ spec requires: #( 'LinearRegex-Inspector' ) ];
		package: 'LinearRegex-Tests-Rust' with: [ spec requires: #( 'LinearRegex-Tests' ) ];
		package: 'LinearRegex-Comparison' with: [ spec requires: #( 'LinearRegex-Tests' ) ];
		package: 'LinearRegex-Generator' with: [ spec requires: #( 'LinearRegex-Tests-Rust' 'TOML' ) ]
]
