; world.gcode
; hello world, for a machine that holds a pen.
;
; Fit a pen where the tool would go, and tape down a sheet at least 130 mm wide
; and 40 mm tall, its bottom left corner at the origin. Z 0 is the pen touching
; the paper. Z 3 is the pen in the air. Nothing here is heated, and nothing is
; extruded. A machine with a hot end will wave it over the bed and draw nothing,
; which is also a way of saying it.
;
; The letters are the turtle's, stroke for stroke, in the order it walks them.
; One of its paces is a millimetre here. The words come out 110 mm long.

G21        ; millimetres
G90        ; every number is a place, not a distance
G0 Z3      ; pen up before anything else
G0 X0 Y0   ; the corner of the sheet

; h. the tall stroke first, then back down it to find the shoulder.
G0 X10 Y10
G1 Z0 F300
G1 X10 Y30 F1200
G1 X10 Y20 F1200
G1 X20 Y20 F1200
G1 X20 Y10 F1200
G0 Z3

; e. begun in the middle, as an e is.
G0 X24 Y15
G1 Z0 F300
G1 X34 Y15 F1200
G1 X34 Y20 F1200
G1 X24 Y20 F1200
G1 X24 Y10 F1200
G1 X34 Y10 F1200
G0 Z3

; l. one stroke. the easiest thing in the file.
G0 X38 Y10
G1 Z0 F300
G1 X38 Y30 F1200
G0 Z3

; l. the same again. it does not know it has done one before.
G0 X42 Y10
G1 Z0 F300
G1 X42 Y30 F1200
G0 Z3

; o. round the square way, and home to where it started.
G0 X46 Y10
G1 Z0 F300
G1 X46 Y20 F1200
G1 X56 Y20 F1200
G1 X56 Y10 F1200
G1 X46 Y10 F1200
G0 Z3

; the gap between the words. twelve millimetres of nothing, crossed in the air.

; w. down, along, and twice a little way up and back, there being no other way across.
G0 X68 Y20
G1 Z0 F300
G1 X68 Y10 F1200
G1 X73 Y10 F1200
G1 X73 Y16 F1200
G1 X73 Y10 F1200
G1 X78 Y10 F1200
G1 X78 Y16 F1200
G1 X78 Y10 F1200
G1 X78 Y20 F1200
G0 Z3

; o. the other o. a machine cannot be asked to do it the same, only to do it again.
G0 X82 Y10
G1 Z0 F300
G1 X82 Y20 F1200
G1 X92 Y20 F1200
G1 X92 Y10 F1200
G1 X82 Y10 F1200
G0 Z3

; r. a stem and a short arm. the pen leaves early.
G0 X96 Y10
G1 Z0 F300
G1 X96 Y20 F1200
G1 X102 Y20 F1200
G0 Z3

; l. a third. it would do these all day.
G0 X106 Y10
G1 Z0 F300
G1 X106 Y30 F1200
G0 Z3

; d. a bowl, and then the long stroke up the back of it.
G0 X110 Y10
G1 Z0 F300
G1 X110 Y20 F1200
G1 X120 Y20 F1200
G1 X120 Y10 F1200
G1 X110 Y10 F1200
G0 Z3
G0 X120 Y10
G1 Z0 F300
G1 X120 Y30 F1200
G0 Z3

; done. 365 mm drawn, 155 mm travelled with the pen up to do it.
; there is no full stop. the greeting has never had one.
G0 X0 Y40  ; stand clear, so the sheet can be lifted out
M2         ; end
