# 3B - Extract writings mask

# 1 - take the text 
seuil A_output.pgm 115 text_raw.pgm

# 2 - clean 

# take out the left things on the border
frame text_raw.pgm 140 border.pgm
geodilat border.pgm text_raw.pgm 8 -1 trash.pgm
sub text_raw.pgm trash.pgm text_raw3.pgm

# get bigger mask for text area
dilatball text_raw3.pgm 2 B_output.pgm 
