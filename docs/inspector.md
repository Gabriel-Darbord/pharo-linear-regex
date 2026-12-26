# In the inspector

The package `LinearRegex-Inspector` adds panes to the inspector of Pharo. Inspect a pattern to see them:

```smalltalk
'(\w+)@(?<host>[a-z]+)|x{2,}?' asLinearRegex inspect
```

## A pattern as a tree

The pane **Tree** shows each part of the pattern, and says in words what it matches.

![The tree of a pattern](images/tree.png)

## A pattern on a text

In the pane **Try** you write a text. Beside it you see the same text with its matches in colours. Two colours take turns, so that you see where one match ends and the next one begins. The table below has each match with its place and its groups. An empty match has no character to paint. The table shows it, with the place before which it is.

![A pattern on a text](images/try.png)

The same pane also opens as a window of its own, with a text that you give:

```smalltalk
(LinearRegexTryPresenter on: '\d+' asLinearRegex)
	text: '12 and 345';
	open
```

## Other objects

- A `LinearRegexMatch` has a pane **Groups**: number, name, place and text of each group.
- A `LinearRegexMigration` has a pane **Report**: see [Coming from Pharo's own engine](migration.md).
