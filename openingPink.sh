# opening
erosion /tmp/dilat /tmp/opening
dilatation $1 /tmp/dilat

# closing
dilatation $1 /tmp/dilat
erosion /tmp/dilat /tmp/opening

