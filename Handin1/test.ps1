clear
ghdl --version
echo ""
ghdl -a --std=08 .\INL1_KA.vhdl .\INL1_KB.vhdl .\INL1_KC.vhdl .\INL1_KD.vhdl .\INL1_TB.vhdl 
ghdl -e --std=08 tb1
ghdl -r --std=08 tb1 --stop-time=50ns --vcd=out.vcd
ghdl -r --std=08 tb1 --stop-time=50ns --vcd=out.vcd | Out-File -FilePath .\tb_results.txt