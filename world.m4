m4_divert(-1)
hello world

The world, for a machine that copies.

Every other copy of it does something with what it is given. This machine
does nothing. It reads a text from the top and writes the same text out,
word for word and stop for stop, and would go on doing so for ever and
never be noticed, except that it may be handed a sheet of words to look out
for and told what to write instead. This is such a sheet. It has two words
on it.

  m4 -P world.m4 anything
  anything | m4 -P world.m4 -

What comes out is what went in, with one thing seen to: every world in it
has been greeted. Wherever the text says world and nobody has said hello,
the hello is supplied. Nothing else is touched. A letter about the weather
comes out as a letter about the weather.

A hello already in the text is not wasted. It is kept, however far back it
was said and whatever it was said to, and the next world to come along is
taken as greeted by it and let through as it stands. A hello is good for
one world. Two of them said in a row are good for one world also; the
machine keeps no account, only whether or not.

A World with a capital is passed, being presumably some other place. So
are worlds, of which this sheet knows nothing, and a worldly person, and
the underworld. The machine goes by whole words and will not look inside
one.

The plain way to write the first rule would be: for world, put hello world.
The machine was given that once. It wrote hello, and then came upon the
world it had just put down, which had not been greeted, and wrote hello,
and came upon the world. It is a thing that reads its own answers. So the
world it writes is written between marks that mean: this one is finished
with, do not look at it again. The marks do not come out.

The marks the machine is born with are the two kinds of single inverted
comma, and no text of any length is free of those; one stray one and the
rest of the letter is taken for a single remark and nothing in it greeted.
So the first thing the sheet does is change them for a pair nobody writes.
It also tells the machine that a line beginning with a hash is not a note
to itself, which it otherwise believes, and would leave every world on
such a line unmet.

The -P matters. Without it the machine answers to some dozens of ordinary
words of its own, among them index and include and define, and a text
using any of them is not safe. With it, those are all put behind a prefix
that no letter has in it. Without it, also, the first line of this sheet
means nothing, and the sheet is merely read out: all of this, and then
the text after it, with every world as it was found.

A world written hard up against a bracket, with no space, is taken by the
machine to have been handed whatever is in the brackets. The sheet hands
it back. Spaces after commas in there may not survive. That is the one
case, and nobody writes like that.

Shown to itself after itself, it says nothing, twice.

m4_changequote
m4_changequote(`<[',`]>')
m4_changecom

m4_define(<[m4_handed]>,
  <[m4_ifelse(<[$1]>, <[0]>, <[]>, <[(<[$2]>)]>)]>)

m4_define(<[world]>,
  <[m4_ifdef(<[m4_greeted]>, <[m4_undefine(<[m4_greeted]>)]>, <[<[hello ]>]>)<[world]>m4_handed(<[$#]>, <[$*]>)]>)

m4_define(<[hello]>,
  <[m4_define(<[m4_greeted]>)<[hello]>m4_handed(<[$#]>, <[$*]>)]>)

m4_divert(0)m4_dnl
