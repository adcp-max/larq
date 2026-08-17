module mux
  (
    output logic [31:0]f,
    input  logic sel, sel2,
    input  logic [31:0]a, b, c, d
  ); 


  wire [31:0]f1, f2, f3, f4;
  wire n_sel, n_sel2;

  and g1[31:0](f1, a, n_sel, n_sel2),
      g2[31:0](f2, b, sel, n_sel2),
      g3[31:0](f3, c, n_sel, sel2),
      g4[31:0](f4, d, sel, sel2);
  or  g5[31:0](f, f1, f2, f3, f4);
  not g6(n_sel, sel),
      g7(n_sel2, sel2);

endmodule
