#let is_print = sys.inputs.at("print", default: none) != none
#let homerule(block: false, body) = context {
	let fg = luma(if is_print { 85% } else { 100% }) + 1pt;
	let bg = luma(90%);
	set text(weight: text.weight + 50)
	if block {
		std.block(stroke: fg, fill: bg, outset: 2pt, body)
	} else {
		std.box(stroke: fg, fill: bg, outset: 1.5pt, baseline: 0pt, body)
	}
}