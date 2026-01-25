# parts without text
inverse B_output.pgm D_inverseMask.pgm

# use the mask to retain the non-text areas of image
mask A_output.pgm D_inverseMask.pgm D_maskedA.pgm

# replace black spots where text was with the blurred text image
add D_maskedA.pgm C_output.pgm D_final_output.pgm

