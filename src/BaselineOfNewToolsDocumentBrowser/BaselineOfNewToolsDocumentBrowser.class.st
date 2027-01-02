Class {
	#name : 'BaselineOfNewToolsDocumentBrowser',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfNewToolsDocumentBrowser',
	#package : 'BaselineOfNewToolsDocumentBrowser'
}

{ #category : 'baselines' }
BaselineOfNewToolsDocumentBrowser >> baseline: spec [
	<baseline>

	spec for: #'common' do: [
		
		self
			microdown: spec;
			iceberg: spec;
			newTools: spec;
			spec2: spec.
		"A project of Pharo. Named without a repository, it comes from the Pharo version"
		spec baseline: 'Manifest' with: [ spec loads: #( 'Core' ) ].

		spec
			package: #'Microdown-RichTextPresenter'
				with: [ spec requires: #( 'Microdown' 'Spec2' ) ];
			package: #'Microdown-RichTextPresenter-Tests'
				with: [ spec requires: #( #'Microdown-RichTextPresenter' 'Spec2Tests' ) ];

			package: #'NewTools-DocumentBrowser'
				with: [ spec requires: #( #'Microdown-RichTextPresenter' 'Manifest' 'NewTools' ) ];
			package: #'NewTools-DocumentBrowser-Tests'
				with: [ spec requires: #( #'NewTools-DocumentBrowser' 'Spec2Tests' ) ];

			package: #'NewTools-DocumentBrowser-GitHubResource'
				with: [ spec requires: #( #'NewTools-DocumentBrowser' 'Iceberg') ];
			package: #'NewTools-DocumentBrowser-GitHubResource-Tests'
				with: [ spec requires: #( #'NewTools-DocumentBrowser' ) ].

		spec
			group: 'Core' with: #(
				'Microdown-RichTextPresenter' 
				'NewTools-DocumentBrowser');
			group: 'Tests' with: #(
				'Core' 
				'Microdown-RichTextPresenter-Tests' 
				'NewTools-DocumentBrowser-Tests' );
			group: 'RichTextPresenter' with: #(
				'Microdown-RichTextPresenter' 
				'Microdown-RichTextPresenter-Tests');
			group: 'GitHubResource' with: #(
				'NewTools-DocumentBrowser-GitHubResource'
				'NewTools-DocumentBrowser-GitHubResource-Tests');
			group: 'Core+Tests' with: #('Core' 'Tests' )
		]
]

{ #category : 'external projects' }
BaselineOfNewToolsDocumentBrowser >> iceberg: spec [

	spec baseline: 'Iceberg' with: [
		spec repository: (self class environment
						 at: #BaselineOfPharo
						 ifPresent: [ :baseline | baseline icebergRepository ]
						 ifAbsent: [ 'github://pharo-vcs/iceberg:Pharo15' ]) ]
]

{ #category : 'external projects' }
BaselineOfNewToolsDocumentBrowser >> microdown: spec [

	spec baseline: 'Microdown' with: [
		spec
			repository: (self class environment
						 at: #BaselineOfPharo
						 ifPresent: [ :baseline | baseline microdownRepository ]
						 ifAbsent: [ 'github://pillar-markup/Microdown:Pharo15/src' ]);
			loads: #( 'RichText' 'ForPharo' ) ]
]

{ #category : 'external projects' }
BaselineOfNewToolsDocumentBrowser >> newTools: spec [

	spec baseline: 'NewTools' with: [
		spec
			repository: (self class environment
						 at: #BaselineOfPharo
						 ifPresent: [ :baseline | baseline newToolsRepository ]
						 ifAbsent: [ 'github://pharo-spec/NewTools:Pharo15/src' ]);
			loads: #( 'Core' ) ]
]

{ #category : 'external projects' }
BaselineOfNewToolsDocumentBrowser >> spec2: spec [

	| repository |
	repository := self class environment
		              at: #BaselineOfPharo
		              ifPresent: [ :baseline | baseline specRepository ]
		              ifAbsent: [ 'github://pharo-spec/Spec:Pharo15/src' ].
	spec
		baseline: 'Spec2' with: [
				spec
					repository: repository;
					loads: #( 'Core' ) ];
		baseline: 'Spec2Tests' with: [
				spec
					className: #BaselineOfSpec2;
					repository: repository;
					loads: #( 'Tests' ) ]
]
