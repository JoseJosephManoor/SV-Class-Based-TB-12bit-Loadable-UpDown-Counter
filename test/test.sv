class test;
   virtual count_if.DR_MP drif;
   virtual count_if.MO_MP moif;
   env e;
   function new(virtual count_if.DR_MP drif, virtual count_if.MO_MP moif);
      this.drif=drif;
      this.moif=moif;
   endfunction  
   task start;
      e=new(drif,moif);
      e.start;
      wait(e.s.total==transactions);
   endtask
   task report;
      e.s.coverage;
   endtask
endclass
