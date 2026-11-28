# Detta script fungerar endast från en linux dator 
# på LiU man Thinlinc:at in i med Forticlient igång.

echo sshar in i muxen2-101 och går in i ~/TSTE12 samt laddar kursmodul
ssh -XC ivajo851@muxen2-101 -- module load courses/TSTE12 && cd TSTE12

# OCKSÅ lADDA NER vscode theme mistletoe för en countdown till julafton
code --install-extension cianray.mistletoe-theme