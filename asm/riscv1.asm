.data





.text
# x5 for qspi address(don't change), x7 for command, x1 for ra, x6 for address, x18 for register offset, x19 for register value, x20 for wait amount.
main:
nop
nop
nop

	# QSPI ADDRESS
	lui x5, 0x10000
	
	# WREN
	li x20, 3
	li x7, 0x506
	jal, x1, set_command
	nop
	nop
	jal, x1, wait_loop
	nop
	nop
	
	# WRDI
	li x20, 3
	li x7, 0x504
	jal, x1, set_command
	nop
	nop
	jal, x1, wait_loop
	nop
	nop
	
	# WREN
	li x20, 3
	li x7, 0x506
	jal, x1, set_command
	nop
	nop
	jal, x1, wait_loop
	nop
	nop
	
	# PP
	
	
	
	# READ
	
	# ERASE
	
	
	# READ
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	# WRR
	li x20, 3000
	li x7, 0x00010501
	li x18, 0x08
	li x19, 0x2000  #SR = 00, CR = 02
	jal x1, set_reg
	nop
	nop
	jal, x1, set_command
	nop
	nop
	jal, x1, wait_loop
	nop
	nop
	
	# WREN
	li x20, 3
	li x7, 0x506
	jal, x1, set_command
	nop
	nop
	jal, x1, wait_loop
	nop
	nop
	
	# PP
	li x20, 100
	
	
	
	
	
	
	j inf_loop
set_address:
nop
nop
nop
	# SET ADDRESS
	sw x6, 0x04(x5)
	ret

set_command:
nop
nop
nop
	# SET COMMAND
	sw x7, 0x00(x5)	
	ret

set_reg:
nop
nop
nop
	# SET REGISTER
	add x18, x18, x5 
	nop
	sw x19, 0x00(x18)
	ret

inf_loop:
	nop
	nop
	nop
	j inf_loop
	
	
	
wait_loop:
nop
nop
nop
	inner_wait:
		nop
		nop
		beqz x20, go_back
		addi x20, x20, -1
		j inner_wait
		
		go_back:
		nop
		nop
			ret  
		
		
#task send_command(
#                  input bit [7:0]instruction, 
#                  input bit [1:0]data_mode,
#                  input bit read_write,
#                  input bit [4:0]dummy_cycles,
#                  input bit [4:0]data_size,
#                  input bit [4:0]prescaler,
#                  input bit sta_clear
#                  );
#                  m_axi_wdata = {sta_clear, prescaler, 4'b1111, data_size, dummy_cycles, read_write, data_mode, instruction};
