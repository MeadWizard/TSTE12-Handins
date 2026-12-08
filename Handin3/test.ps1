clear
ghdl --version
echo ""
echo ""
echo ""
ghdl -a --std=08 .\INL3_KA.vhdl .\INL3_KB.vhdl .\INL3_KC.vhdl .\INL3_KD.vhdl .\INL3_TB.vhdl 
ghdl -e --std=08 tb3
ghdl -r --std=08 tb3 --stop-time=500ns --vcd=out.vcd
ghdl -r --std=08 tb3 --stop-time=500ns --vcd=out.vcd | Out-File -FilePath .\tb_results.txt
echo ""
echo ""
echo ""