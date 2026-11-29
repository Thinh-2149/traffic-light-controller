module circuit(input logic clk, reset, side_request,
 output logic [2:0] phase, clocks_left,
 output logic pending, output logic [1:0] north_south,east_west);
 localparam [1:0] RED=0, AMBER=1, GREEN=2;
 assign north_south=phase==0?GREEN:phase==1?AMBER:RED;
 assign east_west=phase==3?GREEN:phase==4?AMBER:RED;
 always @(posedge clk) begin
  if(reset) begin phase<=0;clocks_left<=4;pending<=0;end
  else begin
   pending<=pending | side_request;
   if(clocks_left>1) clocks_left<=clocks_left-1'b1;
   else case(phase)
    0: if(pending || side_request) begin phase<=1;clocks_left<=2;end
    1: begin phase<=2;clocks_left<=1;end
    2: begin phase<=3;clocks_left<=4;pending<=0;end
    3: begin phase<=4;clocks_left<=2;end
    4: begin phase<=5;clocks_left<=1;end
    default: begin phase<=0;clocks_left<=4;end
   endcase
  end
 end
endmodule
