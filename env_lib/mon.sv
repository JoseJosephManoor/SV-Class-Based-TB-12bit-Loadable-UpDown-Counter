class mon;
virtual count_if.MO_MP moif;
mailbox #(transaction) mbxrf;
mailbox #(transaction) mbxsb;
transaction trans_h, rf, sb;
function new(virtual count_if.MO_MP moif, mailbox #(transaction) mbxrf, mailbox #(transaction) mbxsb);
   this.moif=moif;
   this.mbxrf=mbxrf;
   this.mbxsb=mbxsb;
endfunction
task start;
forever 
begin
   trans_h=new;
   @(moif.mon_cb);
   trans_h.rst=moif.mon_cb.rst;
   trans_h.load=moif.mon_cb.load;
   trans_h.in=moif.mon_cb.in;
   trans_h.out=moif.mon_cb.out;
   trans_h.up=moif.mon_cb.up;
   trans_h.display("Monitored Data");
   rf = new trans_h;
   sb = new trans_h;
   mbxrf.put(rf);
   mbxsb.put(sb);
end
endtask
endclass
