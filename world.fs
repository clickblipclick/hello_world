\ world.fs
\
\ The world, in the language that has no sentences, only words, and
\ lets anyone add to the dictionary. A backslash begins a remark and
\ the remark runs to the end of the line. Round brackets hold what a
\ word expects to find and what it leaves behind; here that is
\ nothing and nothing, every time.
\
\ Nothing is said until the last line but one. Everything before it
\ is vocabulary.

\ The letter that is needed three times is cut once.
: l  ( -- )  [char] l emit ;

\ So is the one that is needed twice.
: o  ( -- )  [char] o emit ;

\ The other five are used once each and get no entry of their own.
: hello  ( -- )  [char] h emit  [char] e emit  l l o ;

\ The space did not have to be made. The language was already
\ keeping one, under that name, and the second word brings it along
\ in front, as a thing carried rather than a thing said.
: world  ( -- )  space  [char] w emit  o  [char] r emit  l  [char] d emit  cr ;

\ The dictionary now has both words in it, and in this language to
\ know a word and to say it are the same act. So the program is:

hello world

\ The stack was empty before and is empty after. Nothing was owed.
bye
