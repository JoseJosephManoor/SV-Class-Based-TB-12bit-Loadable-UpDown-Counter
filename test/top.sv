module top;
  import pkg::*;
  parameter cycle =10;
  bit clk;
  count_if DUV_IF(clk);
  test t;
  load_count DUV(clk,DUV_IF.load, DUV_IF.up, DUV_IF.rst, DUV_IF.in, DUV_IF.out);
  initial begin
  forever #(cycle/2) clk=~clk;
  end
  initial begin
     //if($test$plusargs(""))
     t=new(DUV_IF,DUV_IF);
     t.start;
     t.report;
     $finish;
   end
endmodule

