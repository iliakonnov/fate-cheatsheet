#import "utils.typ": *
#set text(
	lang: "ru",
	font: "Proxima Nova",
	weight: 301, // "light"
	size: 8pt,
)
#set page(
	paper: "a5",
	margin: 0.25in,
)
#set columns(
	gutter: 0.25in
)
#set par(
	justify: true,
)

// Remove chapter number from headings
#set heading(
	numbering: (chapter, ..rest) => {
		rest.pos().map(str).join(".") + "."
	}
)
// Remove chapter numbers from chapter headings, while still stepping the counter.
#show heading.where(level: 1): set heading(numbering: none)
#show heading.where(level: 1): (it) => {
	counter(heading).step(level: 1);
	it
}

// Let the content begin!

#let title = [
	#pagebreak(weak: true);
	#columns(2, [
		#align(horizon+right, [
			= Fate Core: Памятка игрока

			#homerule[с хоумрулами!]
		])

		#colbreak()

		#align(bottom+right, [
			Автор: Илья К.

			Редактор: Леша Н.
		])
	])
	#pagebreak(weak: true);
];

#if not is_print { title }

#include "rules.typ"

#pagebreak()

#include "reference.typ"

#if is_print { title }