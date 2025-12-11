# opening
erosion $1 $2 /tmp/opening
dilation  /tmp/opening $2 /tmp/dilat

# closing
dilation /tmp/dilat $2 /tmp/dilat2
erosion /tmp/dilat2 $2 $3

