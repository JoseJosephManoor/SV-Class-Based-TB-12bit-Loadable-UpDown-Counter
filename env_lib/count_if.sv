interface count_if(input bit clk);
logic rst,load,up;
logic[3:0] in;
logic[3:0] out;
clocking mon_cb @(posedge clk);
   default input #1 output #1;
   input rst, in, load, up, out;
endclocking
clocking drv_cb @(posedge clk);
   default input #1 output #1;
   output rst,up,load,in; 
endclocking
modport DR_MP (clocking drv_cb);
modport MO_MP (clocking mon_cb);
endinterface
