class env;
gen  g;
drv d;
mon m;
rf r;
sb s;
virtual count_if.DR_MP drif;
virtual count_if.MO_MP moif;
mailbox #(transaction) gen2drv;
mailbox #(transaction) mon2rf;
mailbox #(transaction) mon2sb;
mailbox #(transaction) rf2sb;
function new(virtual count_if.DR_MP drif, virtual count_if.MO_MP moif);
   this.drif=drif;
   this.moif=moif;
   gen2drv=new;
   mon2rf=new;
   mon2sb=new;
   rf2sb=new;
   g=new(gen2drv);
   d=new(gen2drv,drif);
   m=new(moif,mon2rf,mon2sb);
   r=new(rf2sb,mon2rf);
   s=new(rf2sb,mon2sb);
endfunction
task start;
fork
   g.start;
   d.start;
   m.start;
   r.start;
   s.start;
join_none
endtask
endclass
