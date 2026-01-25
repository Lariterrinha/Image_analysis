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