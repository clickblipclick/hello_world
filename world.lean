/-
  world.lean

  hello world, with nothing taken on trust.

  Everything else on the premises is asserted. This is the one sheet where
  each claim is followed by the reason for it, in a form a machine will read
  line by line and refuse to pass if a single step is missing. It wants
  Lean 4 and nothing besides: no library is borrowed, there being nothing
  here that needs more than counting.

      lean world.lean

  If that prints nothing, every line below is so. Silence is the highest
  mark the examiner gives.

  There is no examiner on the premises, and this sheet has not yet been
  before one. It was written with care by somebody who could not check it,
  which is the condition every proof was in once. Should the machine object
  to a line, the machine is right, and the line is the one to mend.
-/

/-- The eight marks the two words are made of. The gap is one of them: it is
    struck like any other and takes up the same room. -/
inductive Mark where
  | h | e | l | o | gap | w | r | d
  deriving DecidableEq, Repr

open Mark

def hello : List Mark := [h, e, l, l, o]
def world : List Mark := [w, o, r, l, d]

/-- What is said. -/
def said : List Mark := hello ++ [gap] ++ world

/-! ## Counting -/

/-- It is eleven marks long. -/
theorem eleven : said.length = 11 := rfl

/-- The two words are the same length, which nobody arranged. -/
theorem evenly_matched : hello.length = world.length := rfl

/-- The gap stands exactly in the middle, with five marks on either hand. -/
theorem gap_in_the_middle : said.take 5 = hello ∧ said.drop 5 = gap :: world :=
  ⟨rfl, rfl⟩

/-- How many times a mark is struck. -/
def struck (m : Mark) : List Mark → Nat
  | [] => 0
  | a :: rest => (if a = m then 1 else 0) + struck m rest

/-- Three of the eleven are l. No other mark comes near it. -/
theorem three_ls : struck l said = 3 := by decide

/-- Two are o, one to each word. -/
theorem an_o_each : struck o hello = 1 ∧ struck o world = 1 := by decide

/-- The gap is struck once, and that once is enough to make it two words. -/
theorem one_gap : struck gap said = 1 := by decide

/-- No mark is struck more often than l. -/
theorem l_leads : ∀ m : Mark, struck m said ≤ struck l said := by
  intro m; cases m <;> decide

/-! ## Order -/

/-- The words are not the same word. -/
theorem two_words : hello ≠ world := by decide

/-- Said backwards it is something else. It is not a palindrome and has
    never claimed to be. -/
theorem not_the_same_backwards : said.reverse ≠ said := by decide

/-- World first is a different thing to have said. -/
theorem order_matters : world ++ [gap] ++ hello ≠ said := by decide

/-- Said backwards twice it is what it was. This is true of everything, and
    is proved here for the one case anyway. -/
theorem there_and_back : said.reverse.reverse = said := rfl

/-! ## Turning -/

/-- One turn: the mark at the front goes round to the back. -/
def turn : List Mark → List Mark
  | [] => []
  | a :: rest => rest ++ [a]

/-- The same thing done a number of times. -/
def times {α : Type} : Nat → (α → α) → α → α
  | 0, _, a => a
  | n + 1, f, a => times n f (f a)

/-- A turn loses nothing. -/
theorem nothing_lost : (turn said).length = said.length := rfl

/-- Turned eleven times, it is back where it began. -/
theorem comes_back : times 11 turn said = said := by decide

/-- And not before. There is no shorter way round: at every one of the ten
    stops on the way it reads as something else. -/
theorem not_before : ∀ n, n < 10 → times (n + 1) turn said ≠ said := by decide

/-! ## The logic class

  The table on the wall of the classroom, with `h` for "hello is said" and
  `w` for "there is a world to say it to". These hold whatever `h` and `w`
  turn out to mean, which is the whole advantage of the method. -/

/-- The top row. If hello is said, and saying it promises a world, the world
    is owed. -/
theorem owed (h w : Prop) (is_said : h) (promise : h → w) : w :=
  promise is_said

/-- The bottom row. A promise about what follows hello is kept by never
    saying hello. This was the state of the page before it was written. -/
theorem kept_by_silence (h w : Prop) (unsaid : ¬h) : h → w :=
  fun is_said => absurd is_said unsaid

/-- The second row, the only one where the last column fails: a greeting
    with nobody to receive it breaks the promise. -/
theorem nobody_home (h w : Prop) (is_said : h) (no_world : ¬w) : ¬(h → w) :=
  fun promise => no_world (promise is_said)

/-- Both together is more than either alone, and gives each back on request. -/
theorem both (h w : Prop) (hw : h ∧ w) : h ∧ (h ∨ w) :=
  ⟨hw.left, Or.inl hw.left⟩

/-! ## What is not here

  Nothing above says that the world exists, that it was pleased to be
  greeted, or that anyone was listening. Those were looked at and could not
  be stated in terms the examiner accepts. They are left as exercises, and
  have been for some time.
-/
