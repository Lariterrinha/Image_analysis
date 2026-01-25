# 3B - Extract writings mask

# 1 - take the text 
seuil A_output.pgm 115 B_text_raw.pgm

# 2 - clean 

# take out the left things on the border
frame B_text_raw.pgm 140 B_border.pgm
geodilat B_border.pgm B_text_raw.pgm 8 -1 B_trash.pgm
sub B_text_raw.pgm B_trash.pgm B_text_raw3.pgm

# get bigger mask for text area
dilatball B_text_raw3.pgm 2 B_output.pgm 
