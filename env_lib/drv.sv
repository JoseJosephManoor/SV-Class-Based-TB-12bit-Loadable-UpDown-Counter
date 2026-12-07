class drv;
   virtual count_if.DR_MP drif;
   transaction trans_h;
   mailbox #(transaction) gen2drv;
   function new(mailbox #(transaction) gen2drv, virtual count_if.DR_MP drif);
      this.drif=drif;
      this.gen2drv=gen2drv;
   endfunction
   task start;
      forever
      begin
         gen2drv.get(trans_h);
         @(drif.drv_cb);
         drif.drv_cb.rst <= trans_h.rst; 
         drif.drv_cb.load <= trans_h.load;
         drif.drv_cb.up <= trans_h.up;
         drif.drv_cb.in <= trans_h.in;
         trans_h.display("Data Driven");
      end
   endtask
endclass
