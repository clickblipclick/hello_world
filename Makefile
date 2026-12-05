# Makefile -- the world, for those who would rather be told it was made.
#
# Put this beside world.c and say
#
#   make
#
# and it is made, and says so, and stops. Say it again and you will be told
# that the world is up to date. Nobody else has been willing to put that in
# writing, and make only looked at the time on two files to do it.
#
# The rest are things that people were already saying, taken at their word:
#
#   make world      the world, from source. This is the default, as it should be.
#   make do         a world from whatever is in the house, when there is no compiler
#   make believe    everything that making a world would say, and no world
#   make time       one whole day, forty pictures of it, which is all a day is
#   make way        the world turned to LON degrees:  make way LON=270
#   make certain    the world, made, and then asked what it says
#   make nothing    nothing
#   make amends     the world taken away again, and the directory as it was
#   make friends    the greeting said from this side, and then from the far one
#   make ends meet  the world at 0 and at 360, once round, and the two compared
#   make haste      ten whole turns, four hundred pictures, and only the last one shown
#   make light      the world with the Shade taken off it, which nothing else here can do
#   make sure       the same as make certain, for those who are not
#
# There is no rule to make sense. Ask for it and you will be told as much, in
# those words, by make itself, which has been saying so to everybody for years
# and was not written here. The same goes for peace, and for a difference.
#
# The lines below that begin with a tab must go on beginning with a tab. It is
# the one place in all of this where the kind of nothing matters.

.POSIX:

CC  = cc
LON = 0

world: world.c
	$(CC) -o world world.c -lm
	@echo 'made. it is the small file called world. it was not there before.'

do:
	@if [ -f world.sh ]; then sh world.sh still; \
	 else echo '   ~ # ~'; echo 'hello world'; \
	      echo '(three characters were in the house. it will have to do.)'; fi

believe:
	@echo '$(CC) -o world world.c -lm'
	@echo 'made. it is the small file called world. it was not there before.'
	@echo '(none of that happened. it is no less of a world to look at.)'

time: world
	./world 0 40

way: world
	./world $(LON)

certain: world
	@if [ "`./world | tail -n 1`" = 'hello world' ]; \
	 then echo 'it says hello world. it has been checked, and it always did.'; \
	 else echo 'it says something else. somebody has tidied it.'; exit 1; fi

nothing: ;

amends:
	rm -f world
	@echo 'gone. the source is still here, and so the world is, in the sense that counts.'

friends: world
	@./world | tail -n 1
	@./world 180 | tail -n 1
	@echo '(said once from each side of it. neither side heard the other. it is a start.)'

# Two things are asked for here, and make takes them one at a time, as it takes
# everything. The first only says what the ends are. The second holds them up
# together. It was not arranged to come out the way it does: the land is back
# where it was after one turn, and the sea, and the ice. The At keeps its own
# time and is not. Make will then tell you, in its own words and with a number,
# that this did not work. It has been telling people so for as long as there
# have been months.

ends: world
	@echo 'the world at 0 is one end. the world at 360, once round, is the other.'

meet: world
	@if [ "`./world 0`" = "`./world 360`" ]; \
	 then echo 'they meet. somebody has stopped the At, and should put it back.'; \
	 else echo 'they do not meet. the land came round. the At had gone on without it.'; \
	      echo 'it is out by one character, which is as near as these have ever come.'; \
	      exit 1; fi

# Ten turns are made, every picture of them, and all but the last thrown away
# down a pipe, which is where haste puts most things. The last is the world at
# 3600 degrees, and the land in it is where it stood at none. The At has moved,
# having had the time. Nothing was gained but the asking.

haste: world
	@./world 0 401 | tail -n 26
	@echo '(ten times round, and it is where it was. you saw the four hundred and first.)'

# The Shade is three characters and a habit: the dash, the full stop and the
# small o, with the colon behind it. Each is swapped here for the thing it would
# be at noon. There has never been noon all the way round and there is not now;
# this is one side, lit from both. The last line is left alone, there being an o
# in each of its words that was never land. The full stops out in the sky go too,
# and come back as sea, a little way off the edge. Making light of a thing was
# always going to cost something further out.

light: world
	@./world $(LON) | sed '$$!y/-.o:+/~~##*/'
	@echo '(no night anywhere on it. some of the stars are water now. it could not be helped.)'

sure: certain
	@echo '(that was make certain. it was the same the second way of asking.)'
