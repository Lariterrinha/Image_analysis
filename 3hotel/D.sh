# parts without text
inverse B_output.pgm D1inverseMask.pgm

# use the mask to retain the non-text areas of image
mask A_output.pgm D1inverseMask.pgm D2_maskedA.pgm

# replace black spots where text was with the blurred text image
add D2_maskedA.pgm C_output.pgm D_final_output.pgm

# Step 5: Display the final result for verification.
#display final_output.pgm
