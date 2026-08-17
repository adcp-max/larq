`timescale 1ns/1ps

module tb_mux;
   logic [1:0]count;
   logic [31:0]muxOut;

   mux dut(.f(muxOut[31:0]), .a(32), .b(26), .c(45), .d(12),.sel(count[1]), .sel2(count[0]));

   initial begin
     $monitor($time,"a = %d | b = %d | c = %d | d = %d | sel = %b | sel2 = %b | muxOut = %d", 32, 26, 45, 12, count[1], count[0], muxOut[31:0]);
     for(count = 0; count != 2'b11; count++) #10;     
     #10 $stop;
   end

endmodule: tb_mux