# structuring element (40x1) for horizontal "blurring"
#esedit.tcl 40 1 blur

# erosion to the output using the structuring element created above that makes a blur
erosion A_output.pgm blur C_blurryimg.pgm

# dilation to get back the size of the text region
dilation B_output.pgm blur C_1.pgm

# combining the dilated region with the blurred version of the text
min C_1.pgm C_blurryimg.pgm C_grayscaleText.pgm

# cut the text region from the original image using the mask
mask C_grayscaleText.pgm B_output.pgm C_output.pgm

