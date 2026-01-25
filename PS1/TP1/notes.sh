esedit.tcl 7 7 nome
source ~/.pink.start


# 2A - Fill the black holes in the interior of the white blobs or cells
closing PS4-Images/Test2.pgm ESs/seven PS4-Images/Test22.pgm
openball PS4-Images/Test2.pgm 9 PS4-Images/Test22.pgm
display ./PS4-Images/Test22.pgm

# 3A - Extract Lines which are descending: produce an image like the one above on the right.
    # opcao 1: ./Dilatation PS4-Images/lines.pgm ESs/lines9 PS4-Images/Test3.pgm 

display PS4-Images/lines.pgm ./PS4-Images/Test3.pgm
    # ESs/lines9 was made using a "esedit.tcl 9 9 ESs/lines9": we drow a line like this -> \

# 4A - Smooth the black circle of the image jagged.pgm in order to obtain regular contours.
    # Strategy: Use an Alternating Sequential Filter (Opening followed by Closing, or vice versa) with a ball structuring element.
    # The Opening smooths the object from the inside (removes spikes), and Closing smooths it from the outside (fills notches).

openball PS4-Images/jagged.pgm 5 PS4-Images/jagged_step1.pgm
closeball PS4-Images/jagged_step1.pgm 5 PS4-Images/Test4.pgm
display PS4-Images/jagged.pgm PS4-Images/Test4.pgm

# 5A - Extract the contours of cell2.pgm
    # Estratégia: Gradiente Morfológico Interno (Imagem - Erosão)

    # Passo 1: Definir um Elemento Estruturante (ES) pequeno.
esedit.tcl 3 3 ESs/small_cross

    # Passo 2: Erodir a imagem original
erosion PS4-Images/cell2.pgm ESs/small_cross PS4-Images/cell2_eroded.pgm
sub PS4-Images/cell2.pgm PS4-Images/cell2_eroded.pgm PS4-Images/cell2_contours.pgm
display PS4-Images/cell2_contours.pgm

# 6A - Remove salt and pepper noise (Simple ASF - Alternating Sequential Filter)

    # 1. Remove os pontos brancos (Opening)
    # Sintaxe comum: ./opening [entrada] [raio] [saída]
opening PS4-Images/sofitel.pgm ESs/small_cross PS4-Images/sofitel_step1.pgm

    # 2. Remove os pontos pretos (Closing) aplicado ao resultado do passo 1
closing PS4-Images/sofitel_step1.pgm ESs/small_cross PS4-Images/sofitel_clean_6a.pgm

display PS4-Images/sofitel.pgm PS4-Images/sofitel_clean_6a.pgm

# 7A - Sketching the edges (Morphological Gradient)

    # 1. Dilatar a imagem (fica mais "gorda/clara")
dilation PS4-Images/sofitel2.pgm ESs/small_cross PS4-Images/sof_dil.pgm

    # 2. Erodir a imagem (fica mais "magra/escura")
erosion PS4-Images/sofitel2.pgm ESs/small_cross PS4-Images/sof_ero.pgm

    # 3. Subtrair: A diferença entre a versão "gorda" e a "magra" é a borda.
sub PS4-Images/sof_dil.pgm PS4-Images/sof_ero.pgm PS4-Images/sofitel_edges.pgm

display PS4-Images/sofitel_edges.pgm

# MorphoGraphs and Imagery - Practical session 5

seuil.tcl PS5-Images/cil.pgm  PS5-Images/cil2A.pgm 
areaopening.tcl PS5-Images/cil2A.pgm PS5-Images/cil3.pgm 
areaclosing.tcl PS5-Images/cil2A.pgm PS5-Images/cil3.pgm
#heightmaxima PS5-Images/cil2A.pgm 4 100 PS5-Images/cil3.pgm 
heightselnb.tcl PS5-Images/cil.pgm  PS5-Images/cil2C.pgm 

# 2A - Try to extract the "significant" blobs by thresholding (without using a morphological operator)
seuil PS5-Images/cil.pgm  100  PS5-Images/cil2A.pgm 

# 2B - Extract the "significant" blobs: produce an image like the one above on the right
seuil PS5-Images/cil.pgm  109  PS5-Images/cil2A.pgm 
areaopening PS5-Images/cil2A.pgm 4 440 PS5-Images/cil3.pgm 
display PS5-Images/cil2A.pgm PS5-Images/cil3.pgm 
# 2B again
heightminima PS5-Images/cil.pgm 4 100 PS5-Images/cil2b.pgm
areaopening PS5-Images/cil2b.pgm 4 500 PS5-Images/cil2bb.pgm 
maxima PS5-Images/cil2bb.pgm 4 PS5-Images/cil2bbb.pgm 

display PS5-Images/cil2b.pgm PS5-Images/cil2bb.pgm PS5-Images/cil2bbb.pgm 

# 2C - Same as 2B, but using the operators of the section 'Extra tools.' below 
heightselnb PS5-Images/cil.pgm 4 13 PS5-Images/cil2C.pgm 
areaselnb PS5-Images/cil.pgm 4 10 PS5-Images/cil2C.pgm 
volselnb PS5-Images/cil.pgm 4 10 PS5-Images/cil2C.pgm # veryyy goood
display PS5-Images/cil2Cc.pgm 

heightselnb.tcl PS5-Images/cil.pgm PS5-Images/cil2C.pgm 

convexhull PS5-Images/cil.pgm 0 PS5-Images/testee.pgm

display PS5-Images/cil.pgm PS5-Images/testee.pgm

#### exercice 3
## 3a
closing PS5-Images/s.pgm test PS5-Images/s1.pgm
opening PS5-Images/s1.pgm test PS5-Images/s2.pgm
display PS5-Images/s.pgm PS5-Images/s1.pgm PS5-Images/s2.pgm

## 3b
convexhull PS5-Images/s2.pgm 2 PS5-Images/s3.pgm
display PS5-Images/s3.pgm
seuil.tcl PS5-Images/s2.pgm PS5-Images/s.pgm

# 3B - Extract the writings
# Tools: seuil, convexhull

# 1. Thresholding: Isolate very bright pixels (the text)
# Value 210 is a good guess for bright white text
seuil PS5-Images/s2.pgm 210 PS5-Images/text_raw.pgm

# 2. Convex Hull: Create a shape that encloses the text
# Mode 3 means "Full" (filled polygon), creating a solid mask
convexhull PS5-Images/text_raw.pgm 3 PS5-Images/mask_text.pgm

# Display the mask
display PS5-Images/mask_text.pgm