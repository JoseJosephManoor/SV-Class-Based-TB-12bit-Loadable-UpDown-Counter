class transaction;
rand logic rst,load,up;
rand logic [3:0] in;
logic[3:0] out;
constraint tag
{
   rst dist{1:=1,0:=16};
   load dist{1:=1,0:=16};
   in<13;
}
function void display(string str);
   $display("\n-----------%0s-----------",str);
   $display("Reset      :%0d",rst);
   $display("Load Enable:%0d",load);
   $display("Up/Down    :%0d",up);
   $display("Data in    :%0d",in);
   $display("Data out   :%0d",out);
endfunction
endclass
