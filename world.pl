% world.pl -- the catechism, for a learner that takes nothing on trust.
%
% The questions and answers on the page are got by heart and said back
% standing up. This is the same set written out for a machine that will
% not say anything back unless it can prove it. Give it to a Prolog:
%
%   swipl world.pl
%
% and then ask. A question begins with ?- and ends with a full stop, which
% is the one place hereabouts where the full stop kept its post.
%
%   ?- hello(world).            true.
%   ?- first(What).             What = words ;  What = room.
%   ?- port(Where).             false.
%   ?- catechism.               the whole of it, in order, proved as it goes
%
% Whatever it has not been told it takes to be false. The trade calls this
% the closed world assumption. It was not named after this place, and this
% place has decided not to mind.


% What was there first?  Two words, and room.

first(words).
first(room).


% Who said them?  It is not known. They were found already said.
% So the saying is on record and the sayer is a blank. Ask said(Who, hello,
% world) and you are told that it is true, and not told who, which is a
% machine being honest.

said(_, hello, world).


% To whom were they said?  To the world. It has not answered.

hello(world).

answered(_) :- fail.


% What is the world made of?  Marks. And the marks?  Light, or ink.
% There is no clause for what light is made of. The learner need not go
% further down than that, and here cannot.

mark('#', high_ground).
mark('~', water).
mark('*', ice).
mark(' ', whatever_lies_between).

made_of(world, marks).
made_of(marks, light) :- medium(screen).
made_of(marks, ink)   :- medium(paper).

medium(screen).
medium(paper).


% Why does it turn?  So that every part may have its afternoon.
% Written the long way round: it turns if no part can be found that goes
% without one. The machine checks all four before it will agree.

part(Part) :- mark(_, Part).

afternoon(Part) :- part(Part).

turns(world) :- \+ ( part(Part), \+ afternoon(Part) ).


% What goes round it?  The At, which is its moon, and the visitor, who is not.

goes_round(at, world).
goes_round(visitor, world).

moon(Body, Of) :- goes_round(Body, Of), Body \== visitor.


% What sails upon it?  The Caret: one ship, bound nowhere, and never late.

sails(caret, world).

bound(caret, nowhere).

late(_) :- fail.


% Who lives there?  The Commas, by report. They have not confirmed it.

reported(lives(commas, world)).

confirmed(_) :- fail.

lives(Who, Where) :- reported(lives(Who, Where)), confirmed(lives(Who, Where)).


% Where is the port?  There is no port.
% The machine says "false." It has been asked to say it cheerfully and
% has no setting for that. The full stop is as far as it will go.

port(_) :- fail.


% What is under the world?  The rest of the page.
% And under that?  More has been promised.

under(world, rest_of_the_page).
under(rest_of_the_page, more).

promised(more).

below(Upper, Lower) :- under(Upper, Lower).
below(Upper, Lower) :- under(Upper, Between), below(Between, Lower).


% What may a visitor take away?  Anything that will copy.
% The world is no smaller for it.

copies(_).

may_take(visitor, Thing) :- copies(Thing).

smaller(world) :- fail.


% What must a visitor leave behind?  Nothing. A flag is customary.

must_leave(visitor, _) :- fail.

customary(flag).


% What is the whole of it, in brief?

whole(hello, world).


% And what does the learner say back?
% Not printed. There are no clauses for it, only leave to add one:
%
%   ?- assertz(says_back(learner, hello)).
%
% It is kept until you close the machine, which is longer than the page
% keeps most things.

:- dynamic(says_back/2).


% The whole catechism, said through. Each answer is proved before it is
% given, and where the proof fails the failing is the answer.

ask(Question, Goal, Yes, No) :-
    write(Question), nl,
    (   call(Goal)
    ->  write('   '), write(Yes)
    ;   write('   '), write(No)
    ),
    nl.

catechism :-
    ask('What was there first?',
        ( first(words), first(room) ),
        'Two words, and room.',
        'Nothing. (Somebody has been at the file.)'),
    ask('Who said them?',
        ( said(Who, hello, world), nonvar(Who) ),
        'It is known after all.',
        'It is not known. They were found already said.'),
    ask('To whom were they said?',
        ( hello(world), \+ answered(world) ),
        'To the world. It has not answered.',
        'To the world, which has answered. Write to the page at once.'),
    ask('What is the world made of?',
        made_of(world, marks),
        'Marks.',
        'It could not be proved to be made of anything.'),
    ask('And what are the marks made of?',
        ( made_of(marks, light), made_of(marks, ink) ),
        'Light, where there is a screen. Ink, where there is paper.',
        'Neither light nor ink. You are reading this by some third means.'),
    ask('Why does it turn?',
        turns(world),
        'So that every part may have its afternoon. All four were checked.',
        'It does not. Some part has been left in the morning.'),
    ask('What goes round it?',
        ( moon(at, world), \+ moon(visitor, world) ),
        'The At, which is its moon, and the visitor, who is not.',
        'The matter is in dispute.'),
    ask('What sails upon it?',
        ( sails(caret, world), bound(caret, nowhere), \+ late(caret) ),
        'The Caret: one ship, bound nowhere, and never late.',
        'Nothing that could be proved punctual.'),
    ask('Who lives there?',
        lives(_, world),
        'Somebody has confirmed it.',
        'The Commas, by report. They have not confirmed it.'),
    ask('Where is the port?',
        port(_),
        'A port has been found. This was not expected.',
        'There is no port.'),
    ask('What is under the world?',
        under(world, rest_of_the_page),
        'The rest of the page.',
        'Nothing is under it.'),
    ask('And what is under that?',
        ( below(world, More), promised(More) ),
        'More has been promised. It has so far always come.',
        'Nothing has been promised.'),
    ask('What may a visitor take away?',
        ( may_take(visitor, anything), \+ smaller(world) ),
        'Anything that will copy. The world is no smaller for it.',
        'Nothing, or the world would be the less.'),
    ask('What must a visitor leave behind?',
        must_leave(visitor, _),
        'Something, it seems.',
        'Nothing. A flag is customary.'),
    ask('What is the whole of it, in brief?',
        whole(hello, world),
        'hello world',
        'It will not go into two words any more.'),
    ask('And what does the learner say back?',
        says_back(learner, Said),
        Said,
        ' ').
