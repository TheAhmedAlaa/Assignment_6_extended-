import parameters_pkg::*;
module alsu_SVA (
    input signed [2:0] A,
    input signed [2:0] B,
    input cin,
    input serial_in,
    input red_op_A,
    input red_op_B,
    input [2:0] opcode,
    input bypass_A,
    input bypass_B,
    input clk,
    input rst,
    input direction,
    input reg [15:0] leds,
    input  reg signed [5:0] out);
  property ADDp;
  @(posedge clk) disable iff(rst||bypass_A||bypass_B||red_op_A||red_op_B)
     opcode == 3'b010 |-> ##2 {$signed(out) == ($past(
    $signed(A),2)+$past($signed(B),2)+$signed({0,$past(cin,2
    )}))};
    
  endproperty
  
  property MULTp;
  disable iff(rst||bypass_A||bypass_B||red_op_A||red_op_B)
    @(posedge clk) opcode == 3'b011 |-> ##2 out == ($past(
        A, 2
    ) * $past(
        B, 2
    ));
  endproperty
  property SHIFTp_direction1;
  disable iff(rst||bypass_A||bypass_B||red_op_A||red_op_B)
    @(posedge clk) (opcode == 3'b100 && direction) |-> ##2 out == {$past(
        out[4:0],1
    ), $past(serial_in,2)};
  endproperty
  property SHIFTp_direction0;
  disable iff(rst||bypass_A||bypass_B||red_op_A||red_op_B)
    @(posedge clk) (opcode == 3'b100 && ~direction) |-> ##2 out == {$past(serial_in,2), $past(
        out[5:1],1
    )};
  endproperty
  property ROTATEp_direction1;
  disable iff(rst||bypass_A||bypass_B||red_op_A||red_op_B)
    @(posedge clk) (opcode == 3'b101 && direction) |-> ##2 out == {$past(
        out[4:0]
    ), $past(
        out[5]
    )};
  endproperty
  property ROTATEp_direction0;
  disable iff(rst||bypass_A||bypass_B||red_op_A||red_op_B)
    @(posedge clk) (opcode == 3'b101 && !direction) |-> ##2 out == {$past(
        out[0]
    ), $past(
        out[5:1]
    )};
  endproperty
  property red_op_A_OR;
  disable iff(rst||bypass_A||bypass_B)
    @(posedge clk) (opcode == 3'b000 && red_op_A) |-> ##2 out == {|$past(
        A, 2
    )};
  endproperty
  property red_op_B_OR;
  disable iff(rst||bypass_A||bypass_B)
    @(posedge clk) (opcode == 3'b000 && red_op_B&& ~red_op_A) |-> ##2 out == {|$past(
        B, 2
    )};
  endproperty
  property OR_p;
  disable iff(rst||bypass_A||bypass_B||red_op_A||red_op_B)
    @(posedge clk) (opcode == 3'b000) |-> ##2 {out == ($past(
        A, 2
    ) | $past(
        B, 2
    ))};
  endproperty
  property red_op_A_XOR;
  disable iff(rst||bypass_A||bypass_B)
    @(posedge clk) (opcode == 3'b001 && red_op_A) |-> ##2 out == {^$past(
        A, 2
    )};
  endproperty
  property red_op_B_XOR;
  disable iff(rst||bypass_A||bypass_B)
    @(posedge clk) (opcode == 3'b001 && red_op_B&& ~red_op_A) |-> ##2 out == {^$past(
        B, 2
    )};
  endproperty
property XOR_p;
  disable iff(rst || bypass_A || bypass_B || red_op_A || red_op_B)
    @(posedge clk)
      (opcode == 3'b001) |-> ##2 (out == ($past(A,2) ^ $past(B,2)));
endproperty

  property invalid_p;
  disable iff(rst||bypass_A||bypass_B)
    @(posedge clk) (opcode == 3'b110 || opcode == 3'b111) |-> ##2 ~out;
  endproperty
  property bypass_Ap;
  disable iff(rst||red_op_A||red_op_B)
    @(posedge clk) bypass_A |-> ##2 out == ($past(
        A, 2
    ));
  endproperty
  property bypass_Bp;
  disable iff(rst||red_op_A||red_op_B)
    @(posedge clk) (bypass_B&&~bypass_A) |-> ##2 out == $past(
        B, 2
    );
  endproperty
  property leds_invalid;
  disable iff(rst||bypass_A||bypass_B)
    @(posedge clk) (opcode==3'b110||opcode==3'b111||(~(opcode==3'b000||opcode==3'b001)&&(red_op_A||red_op_B)))|->##2(leds!=$past(
        leds
    ));
  endproperty
property leds_valid;
  @(posedge clk) disable iff(rst)
    (!(( (red_op_A || red_op_B) && (opcode[1] || opcode[2]) ) ||(opcode[1] && opcode[2])) ) |-> ##2 (leds == 0);
endproperty
  property resetp;
    @(posedge clk) rst |=> (~out && ~leds);
  endproperty
  ADDp_: assert property (ADDp) else $error("Assertion ADDp_ failed!");
  MULTp_: assert property (MULTp) else $error("Assertion MULTp_ failed!");
  SHIFTp_direction1_: assert property (SHIFTp_direction1) else $error("Assertion SHIFTp_direction1_ failed!");
  SHIFTp_direction0_: assert property (SHIFTp_direction0) else $error("Assertion SHIFTp_direction0_ failed!");
  ROTATEp_direction1_: assert property (ROTATEp_direction1) else $error("Assertion ROTATEp_direction1_ failed!");
  ROTATEp_direction0_: assert property (ROTATEp_direction0) else $error("Assertion ROTATEp_direction0_ failed!");
  red_op_A_OR_: assert property (red_op_A_OR) else $error("Assertion red_op_A_OR_ failed!");
  red_op_B_OR_: assert property (red_op_B_OR) else $error("Assertion red_op_B_OR_ failed!");
  OR_p_: assert property (OR_p) else $error("Assertion OR_p_ failed!");
  red_op_A_XOR_: assert property (red_op_A_XOR) else $error("Assertion red_op_A_XOR_ failed!");
  red_op_B_XOR_: assert property (red_op_B_XOR) else $error("Assertion red_op_B_XOR_ failed!");
  XOR_p_: assert property (XOR_p) else $error("Assertion XOR_p_ failed!");
  invalid_p_: assert property (invalid_p) else $error("Assertion invalid_p_ failed!");
  bypass_Ap_: assert property (bypass_Ap) else $error("Assertion bypass_Ap_ failed!");
  bypass_Bp_: assert property (bypass_Bp) else $error("Assertion bypass_Bp_ failed!");
  leds_invalid_: assert property (leds_invalid) else $error("Assertion leds_invalid_ failed!");
  leds_valid_: assert property (leds_valid) else $error("Assertion leds_valid_ failed!");
  resetp_: assert property (resetp) else $error("Assertion resetp_ failed!");
  ADDp_c: cover property (ADDp);
  MULTp_c: cover property (MULTp);
  SHIFTp_direction1_c: cover property (SHIFTp_direction1);
  SHIFTp_direction0_c: cover property (SHIFTp_direction0);
  ROTATEp_direction1_c: cover property (ROTATEp_direction1);
  ROTATEp_direction0_c: cover property (ROTATEp_direction0);
  red_op_A_OR_c: cover property (red_op_A_OR);
  red_op_B_OR_c: cover property (red_op_B_OR);
  OR_p_c: cover property (OR_p);
  red_op_A_XOR_c: cover property (red_op_A_XOR);
  red_op_B_XOR_c: cover property (red_op_B_XOR);
  XOR_p_c: cover property (XOR_p);
  invalid_p_c: cover property (invalid_p);
  bypass_Ap_c: cover property (bypass_Ap);
  bypass_Bp_c: cover property (bypass_Bp);
  leds_invalid_c: cover property (leds_invalid);
  leds_valid_c: cover property (leds_valid);
  resetp_c: cover property (resetp);
endmodule
