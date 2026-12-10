Detta är en samling hemläxor från kursen TSTE12 Design of Digital Systems / Konstruktion av digitala system som för mig går HT2 2026.

## Förklaring

I varje Handin-mapp finns källkoden för varje deluppgift (INLX_KX), 
en testbänk (INLX_TB) och 
teori-svar (INLX_TheoryAnswers). 

För att köra tester kör ```./run_tests.ps1``` (windows powershell script) eller ```./run_tests.sh``` i vardera handin-mapp. Jag orkade inte göra en makefile.

Inspektera vågform genom att öppna out.vcd med Surfer (finns som vscode extension).

Det finns också resultatet av en testkörning (tb_result.txt).

## GHDL

Ladda ner GHDL på [Windows](https://winstall.app/apps/ghdl.ghdl.ucrt64.mcode):
```
winget install -e --id ghdl.ghdl.ucrt64.mcode
```

Ladda ner GHDL på Ubuntu/Debian: 
```
sudo apt update
sudo apt install GHDL
```

Ladda ner GHDL på Arch:
```
sudo pacman -S ghdl
```

Verfiera med
```
ghdl --version
```

## Surfer

Ladda ner Surfer i VSCode:
```
code --install-extension surfer-project.surfer
```
