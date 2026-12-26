Extension { #name : 'LinearRegex' }

{ #category : '*LinearRegex-Inspector' }
LinearRegex >> inspectionTree: aBuilder [
	"The parts of the pattern, and what each does."

	<inspectorPresentationOrder: 1 title: 'Tree'>
	^ aBuilder newTreeTable
		  addColumn: (SpStringTableColumn title: 'Pattern' evaluated: [ :node | pattern copyFrom: node start to: node stop ]);
		  addColumn: (SpStringTableColumn title: 'What it matches' evaluated: [ :node | node title ]);
		  roots: { tree };
		  children: [ :node | node parts ];
		  expandAll;
		  yourself
]

{ #category : '*LinearRegex-Inspector' }
LinearRegex >> inspectionTry [

	<inspectorPresentationOrder: 2 title: 'Try'>
	^ LinearRegexTryPresenter on: self
]
