#!/bin/bash
# 3B - Extract writings mask



# 1 - take the text 
seuil s_clean.pgm 115 text_raw.pgm

# 2 - clean 

# take out the left things on the border
frame text_raw.pgm 140 border.pgm
geodilat border.pgm text_raw.pgm 8 -1 trash.pgm
sub text_raw.pgm trash.pgm text_raw3.pgm

# Remove little dots
areaopening text_raw3.pgm ball.pgm text_raw4.pgm 

heightminima text_raw3.pgm 4 20  text_raw4.pgm 
heightselnb text_raw3.pgm 4 32 text_raw4.pgm



volmaxima text_raw5.pgm 4 text_raw6.pgm
areaselnb text_raw4.pgm 4 2 text_raw5.pgm

convexhull text_raw5.pgm 3 text_raw6.pgm



display text_raw4.pgm text_raw5.pgm
# 2. clean the thing
dilation text_raw4.pgm ball.pgm text_raw5.pgm

#opening text_raw.pgm ball.pgm text_raw1.pgm
# 3. Convex Hull (Mode 3 = Full) - box into the text
convexhull text_filtered.pgm 3 mask_text.pgm

display mask_text.pgm