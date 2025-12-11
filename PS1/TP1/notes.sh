esedit.tcl 7 7 nome

# 2A - Fill the black holes in the interior of the white blobs or cells
closing PS4-Images/Test2.pgm ESs/seven PS4-Images/Test22.pgm
openball PS4-Images/Test2.pgm 9 PS4-Images/Test22.pgm
display ./PS4-Images/Test22.pgm

# 3A - Extract Lines which are descending: produce an image like the one above on the right.
opening PS4-Images/lines.pgm ESs/lines3 PS4-Images/Test3.pgm
display ./PS4-Images/Test3.pgm
