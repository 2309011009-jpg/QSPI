package states_pkg;
	typedef enum logic [2:0] {IDLE    = 3'b000, 
                              COMMAND = 3'b001, 
                              ADDRESS = 3'b010, 
                              DUMMY   = 3'b011, 
                              TX_DATA = 3'b100, 
                              RX_DATA = 3'b101,
                              LAST    = 3'b110, 
                              XXX     = 3'b111} state_e;
                            
    typedef enum logic [1:0] {SINGLE_MODE = 2'b01,
                              DUAL_MODE   = 2'b10,
                              QUAD_MODE   = 2'b11  } mode_e;
                              
    typedef enum logic       {WRITE = 1,
                              READ  = 0  } operation_e;
endpackage
