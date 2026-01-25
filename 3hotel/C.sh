# structuring element (40x1) for horizontal "blurring"
#esedit.tcl 40 1 blur

# erosion to the output using the structuring element created above that makes a blur
erosion A_output.pgm blur blurryimg.pgm

# dilation to get back the size of the text region
dilation B_output.pgm blur C1.pgm

# combining the dilated region with the blurred version of the text
min C1.pgm blurryimg.pgm CgrayscaleText.pgm

# cut the text region from the original image using the mask
mask CgrayscaleText.pgm B_output.pgm C_output.pgm

