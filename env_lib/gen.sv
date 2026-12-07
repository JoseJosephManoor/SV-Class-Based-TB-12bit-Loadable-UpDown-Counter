class gen;
   mailbox #(transaction) gen2drv;
   function new(mailbox #(transaction) gen2drv);
      this.gen2drv=gen2drv;
   endfunction
   task start;
      transaction trans_h;
      repeat(transactions)
      begin
         trans_h=new;
         assert(trans_h.randomize);
         gen2drv.put(trans_h);
      end
   endtask
endclass
