module load_count(input clk,load,up,rst, input[3:0] in, output reg[3:0] out);
always@(posedge clk or posedge rst)
begin
   if(rst) 
   begin
      out<=0;
   end
   else if(load && (in<=4'd11))
   begin
      out<=in; 
   end
   else if(up && (out<4'd11))
   begin
      out<=out+1'b1;
   end
   else if((out==4'd11) && up)
      out<=4'd0;
   else if((out==4'd0) && !up)
      out<=4'd11;
   else 
   begin
      out<=out-1'b1;
   end
end
endmodule

