// world.ino -- the light, as something that can be stood on a shelf.
//
// The lamp in the margin of the world was a star, and no wire runs to it.
// This one is the other kind. It wants a small board of the sort that is
// sold with one lamp already soldered on, a lead, and somewhere to be put
// down. Nothing else is to be bought. Load it once and the board keeps it:
// take the lead away, give it any current at all, and it begins again from
// the first letter without being asked, in a drawer if that is where it is.
//
// It has one message and no way to be given another while it is going.
// There is no button. The message is the card nailed inside the door,
// copied here as it hangs there: a point is short, a stroke is long, a
// space is the end of a letter, and the bar is the gap between the words.

const char CARD[] = ".... . .-.. .-.. ---/.-- --- .-. .-.. -..";

// One short flash, in thousandths of a second. Everything else is counted
// in these. It is slow by the standard of the old wire and was set slow on
// purpose: at this pace a round takes a little over four of the world's
// days, which is what the one in the margin takes, so that the two may be
// set going side by side and left to fall out of step in their own time.
const unsigned long UNIT = 300;

// The long dark after the last letter, so that it can be told where the
// sentence begins. A lamp that never stopped would only be saying dots.
const unsigned long DARK = 3900;

// Which lamp. The board knows where its own is. If a better one is wired
// on, between a leg and the ground with a resistor to keep it civil, put
// the number of the leg here instead.
const int LAMP = LED_BUILTIN;

void lit(unsigned long units) {
  digitalWrite(LAMP, HIGH);
  delay(units * UNIT);
  digitalWrite(LAMP, LOW);
  delay(UNIT);                        // the dark that belongs to every flash
}

void setup() {
  pinMode(LAMP, OUTPUT);
  digitalWrite(LAMP, LOW);

  // Said once down the lead as well, in letters, for anyone who has the
  // other end of it and is watching. The lamp does not wait to see whether
  // anyone is. After this the lead is only for the current.
  Serial.begin(9600);
  Serial.println("hello world");
}

void loop() {
  for (unsigned int i = 0; CARD[i] != '\0'; i++) {
    switch (CARD[i]) {
      case '.': lit(1); break;
      case '-': lit(3); break;
      case ' ': delay(2 * UNIT); break;   // with the one already spent: three
      case '/': delay(6 * UNIT); break;   // with the one already spent: seven
    }
  }
  delay(DARK);

  // And round again. Nothing is counted and nothing is kept: the board has
  // room to remember how many times it has said it, and has not been asked
  // to. One hundred and twelve short darks and lights, then the long one;
  // thirty-seven seconds and a half. In a year that is some eight hundred
  // and forty thousand greetings, to a room.
  //
  // It will not draw a moth. That is not in the sketch. One may come.
}
