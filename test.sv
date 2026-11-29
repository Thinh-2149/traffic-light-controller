`timescale 1ns/1ps
module test;
 logic clk=0,reset,side_request; wire [2:0] phase,clocks_left; wire pending; wire [1:0] north_south,east_west;
 circuit dut(.*);
 logic [12:0] cases [0:57];
 logic [10:0] expected;
 integer i, trace;
 initial begin
  $readmemh("vectors.hex", cases);
  $dumpfile("trace.vcd"); $dumpvars(0, test);
  trace=$fopen("trace.tsv","w");
  if (!trace) $fatal(1,"Cannot open trace.tsv");
  $fdisplay(trace,"cycle\tinputs\toutputs");
  for(i=0;i<58;i=i+1) begin
   {reset,side_request,expected}=cases[i];
   #5; clk=1; #5;
   if ({phase,clocks_left,pending,north_south,east_west} !== expected)
    $fatal(1,"Vector %0d: expected %h got %h",i,expected,{phase,clocks_left,pending,north_south,east_west});
   $fdisplay(trace,"%0d\t%h\t%h",i,{reset,side_request},{phase,clocks_left,pending,north_south,east_west});
   clk=0;
  end
  $fclose(trace); $display("PASS: 58 vectors"); $finish;
 end
endmodule
