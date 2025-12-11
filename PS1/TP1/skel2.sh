echo $1
echo $2
inverse $1 /tmp/inverted
./Dilatation /tmp/inverted $2 /tmp/dilated
inverse /tmp/dilated /tmp/erosion

