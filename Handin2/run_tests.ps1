clear
ghdl --version
echo ""
ghdl -a --std=08 .\INL2_KA.vhdl .\INL2_KB.vhdl .\INL2_KC.vhdl .\INL2_KD.vhdl .\INL2_TB.vhdl 
ghdl -e --std=08 tb2
ghdl -r --std=08 tb2 --stop-time=100ns --vcd=out.vcd
ghdl -r --std=08 tb2 --stop-time=100ns --vcd=out.vcd | Out-File -FilePath .\tb_results.txt