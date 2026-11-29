% Estilo BibTeX numérico para os livros desta coletânea.
ENTRY { author title year edition publisher isbn url note } {} {}
INTEGERS { nameptr numnames entry.number }
STRINGS { s t }
FUNCTION {not}
{ { #0 } { #1 } if$ }
FUNCTION {format.names}
{ 's :=
  #1 'nameptr :=
  s num.names$ 'numnames :=
  ""
  { nameptr numnames > not }
  { s nameptr "{vv~}{ll}{, f.}" format.name$ 't :=
    nameptr #1 > { "; " * } 'skip$ if$
    t *
    nameptr #1 + 'nameptr :=
  }
  while$
}
FUNCTION {begin.bib}
{ #0 'entry.number :=
  "\begin{thebibliography}{99}" write$ newline$
}
FUNCTION {book}
{ entry.number #1 + 'entry.number :=
  entry.number #4 =
    { "\BookBibliographyBreak" write$ newline$ }
    'skip$
  if$
  "\bibitem{" write$ cite$ write$ "}" write$ newline$
  author format.names write$ " (" write$ year write$ ").\par" write$ newline$
  title write$ ".\par" write$ newline$
  edition empty$ 'skip$ { edition write$ ". " write$ } if$
  publisher write$ ".\par" write$ newline$
  isbn empty$ 'skip$
    { "ISBN: " write$ isbn write$ ".\par" write$ newline$ } if$
  url empty$ 'skip$
    { "\url{" write$ url write$ "}\par" write$ newline$ } if$
  note empty$ 'skip$
    { "\BookBibNote{" write$ note write$ "}" write$ newline$ } if$
  newline$
}
FUNCTION {default.type} { book }
FUNCTION {end.bib}
{ "\end{thebibliography}" write$ newline$ }
READ
EXECUTE {begin.bib}
ITERATE {call.type$}
EXECUTE {end.bib}
