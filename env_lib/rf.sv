class rf;
   transaction tran_h, cp2sb;
   mailbox #(transaction) rf2sb;
   mailbox #(transaction) mbxrf;
   static logic [3:0] count;
   function new(mailbox #(transaction) rf2sb, mailbox #(transaction) mbxrf);
      this.rf2sb=rf2sb;
      this.mbxrf=mbxrf;
   endfunction
   virtual task run(transaction tran_h);
			if((tran_h.load == 1'b1) && (tran_h.in<12)) 
				count = tran_h.in;
			else 
			begin
				if(tran_h.up == 1'b1)
				begin
					if(count == 4'd11)
					begin
						count = 4'd0;
					end
					else
					begin
						count = count + 1'b1;
					end
				end
				else
				begin
					if(count == 4'd0)
					begin
						count = 4'd11;
					end
					else
					begin
						count = count - 1'b1;
					end
				end
			end
   endtask
   virtual task start;
      forever begin
         mbxrf.get(tran_h);
         if(tran_h.rst)
         begin
            count=0;
            tran_h.out=count;
         end
         else
         begin 
            tran_h.out=count;
            run(tran_h);
         end
         cp2sb=new tran_h;
         rf2sb.put(cp2sb);
      end
   endtask
 
endclass
