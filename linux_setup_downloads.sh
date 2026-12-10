# Detta script fungerar endast från en linux dator 
# på LiU man Thinlinc:at in i med Forticlient igång.
# echo sshar in i muxen2-101 och går in i ~/TSTE12 samt laddar kursmodul
# ssh -XC ivajo851@muxen2-101 -- module load courses/TSTE12 && cd TSTE12

# Ladda ner program
# winget install -e --id ghdl.ghdl.ucrt64.mcode
# winget install -e --id Microsoft.VisualStudioCode

# Ladda ner extensions
code --install-extension puorc.awesome-vhdl         # vhdl syntax highlight
code --install-extension surfer-project.surfer      # waveform viewer
code --install-extension nachocab.pdf-dark-mode     # pdf darkmode
code --install-extension ms-vscode.powershell       # powershell syntax highlight
code --install-extension cianray.mistletoe-theme    # tema