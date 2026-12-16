#!/bin/sed -nf
# hello world
#
# The world, for something that is only passing through.
#
# Every other copy of it is a thing to open. This one is a place to stand in
# a stream. Whatever is sent past it, a letter, a ledger, somebody else's
# page, is read once from the top, in the order it was written, and searched
# for the greeting: an h, and somewhere after that an e, and after that an l,
# and so on, as far as it goes. Nothing is put in that was not there.
#
#   sed -nf world.sed anything
#   anything | sed -nf world.sed
#
# What comes out is one line: as much of the greeting as was in it. Most
# things of any length have the whole of it and have never been told.
# A short thing may get as far as "hel" and stop, and that is its answer
# and not an error. A thing with no h in it gets no line at all, there
# being nothing to say to it. Nothing sent in gets nothing back: this is
# an editor, and cannot speak first.
#
# It needs no world to run. It has never seen one.

# Wait for the end. A greeting may begin on the first line and not be
# finished until the last, and nothing can be said until that is known.
H
$!d
x

# Capitals are let in as what they are capitals of. Nobody is refused
# a greeting for having begun a sentence.
y/HELOWRD/helowrd/

# Seven letters are wanted. Everything else in the stream is let go here,
# which is nearly all of it: the other nineteen, the figures, the stops,
# the ends of lines, and whatever it was actually about.
s/[^helowrd]//g

# A mark is set down at the head of what is left. What has been found is
# kept to the left of the mark, and what has still to be looked through
# to the right of it.
s/^/:/

# Now the ten, one at a time, each looked for only after the one before
# it was found. The mark moves up to wherever the letter was. Whatever
# was passed over on the way is dropped, and is not gone back for.
s/^:[^h]*h/h:/
s/^h:[^e]*e/he:/
s/^he:[^l]*l/hel:/
s/^hel:[^l]*l/hell:/
s/^hell:[^o]*o/hello:/
s/^hello:[^w]*w/hellow:/
s/^hellow:[^o]*o/hellowo:/
s/^hellowo:[^r]*r/hellowor:/
s/^hellowor:[^l]*l/helloworl:/
s/^helloworl:[^d]*d/helloworld:/

# The mark comes up, and takes with it everything that was never reached.
s/:.*//

# The space was not looked for. It is the one part of the greeting that
# is supplied, a stream having no shortage of nothing between things,
# and it goes in only if there is something to put on the far side of it.
s/^hello\(.\)/hello \1/

# One line, if there is anything on it.
/./p
