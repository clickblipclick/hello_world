# world.feature
#
# What the world is supposed to do, written down so that it can be checked.
#
# The makers guaranteed it round and saying hello, and then had no way of
# telling whether it still was, other than going to look, which is what they
# had been doing. This is the going to look, set out in steps, in the form
# that such things are set out in: given this, when that, then the other.
# A machine can be made to read it and report. No machine has been. It has
# been run by hand, by whoever was passing, and the results are in the margin
# in pencil where there are any.
#
#   cucumber world.feature        if you keep a cucumber
#   read it and look up            otherwise
#
# Nothing below has ever failed. Two of them have never been run.

Feature: hello world
  In order to be greeted
  As anybody at all
  I want a small world that says hello and goes round

  Background:
    Given a page
    And a world on it
    And nothing else that matters

  Scenario: The greeting
    When a visitor arrives
    Then the world says "hello world"
    And it does not wait to be said hello to first
    And it does not say it again, having meant it

  Scenario: The greeting, with nobody there
    Given no visitor
    When nothing happens
    Then the world says "hello world"
    # Cannot be observed without spoiling the given. Passed on trust.

  Scenario: Turning
    Given the world is facing one way
    When about nine seconds have gone by
    Then it is facing that way again
    And it has seen everything in between
    And it does not mention it

  Scenario: Turning, unwatched
    Given the visitor has looked away
    When the visitor looks back
    Then the world is not where it was left
    But it is where it would have been
    # This is the whole of the argument that it kept going. It is accepted.

  Scenario: Day and night
    Given a side in the light
    And a side out of it
    When the line between them is looked for
    Then it has moved
    And both sides are still accounted for

  Scenario Outline: What is on it
    When the <thing> is looked for
    Then there <is> <how many>
    And it is made of "<mark>"

    Examples:
      | thing     | is  | how many         | mark |
      | sea       | is  | most of it       | ~    |
      | continent | is  | one              | #    |
      | ice       | is  | two lots         | *    |
      | ship      | is  | one              | ^    |
      | moon      | is  | one, when round  | @    |
      | stars     | are | enough           | '    |
      | port      | is  | none             |      |

  Scenario: The ship
    Given a ship
    And nowhere for it to arrive
    When any amount of time has gone by
    Then the ship is under way
    And this is not a fault

  Scenario: The moon
    Given the moon has gone round the back
    When it is waited for
    Then it comes round
    But not because it was waited for

  Scenario: The inhabitants
    Given the Commas have been reported
    When they are asked to confirm it
    Then no answer is received
    And the step is marked pending
    # Pending since the first run. It is the oldest pending step there is
    # and nobody will take the mark off, in case that is what they wanted.

  Scenario: A reply
    Given the world has said "hello world"
    When the visitor says "hello" back
    Then nothing on the world changes
    And something in the room has
    # Out of scope. Left in because it keeps passing.

  Scenario: Leaving
    Given a visitor who has seen enough
    When the page is closed
    Then the world is not closed
    And the next visitor finds it turning
    And is greeted as if the first had never come
    # Never run. Whoever could run it has by then gone.

  Scenario: Reading this file
    Given a reader who has got this far
    When they look up at the world
    Then it is still doing all of the above
    And it has not read the file
