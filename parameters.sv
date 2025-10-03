package parameters_pkg;
  typedef enum bit [2:0] {
    OR,
    XOR,
    ADD,
    MULT,
    SHIFT,
    ROTATE,
    INVALID_6,
    INVALID_7
  } opcode_typedef;  //defining an opcode so it takes these values only 
  parameter MAXPOS = 3;
  parameter MAXNEG = -4;
  parameter ZERO = 0;  //parameters for easy use
  parameter INPUT_PRIORITY = "A";
  parameter FULL_ADDER = "ON";
endpackage
