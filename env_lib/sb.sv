class sb;
 transaction exp,act;
 mailbox #(transaction) rf2sb;
 mailbox #(transaction) mbxsb;
 static int pass=0;
 static int fail=0;
 static int total=0;
 covergroup cg;
 reset:coverpoint act.rst
 {
   bins reset = {1};
   bins none= {0};
 }
 loaded:coverpoint act.load
 {
   bins on = {1};
   bins off = {0};
 }
 up_down:coverpoint act.up
{
 bins go ={1};
 bins down = {0};
}
 data_in:coverpoint act.in
{
  bins min = {[0:3]};
  bins mid = {[4:7]};
  bins last = {[8:11]};
}
 data_out:coverpoint act.out
{
  bins min1 = {[0:3]};
  bins mid1 = {[4:7]};
  bins last1 = {[8:11]};
}
load_up : cross up_down,loaded,reset;
endgroup
function new (mailbox #(transaction) rf2sb, mailbox #(transaction) mbxsb);
   this.rf2sb=rf2sb;
   this.mbxsb=mbxsb;
   cg=new;
endfunction
virtual task start;
  exp=new;
  act=new;
  forever begin
     mbxsb.get(act);
     rf2sb.get(exp);
     cg.sample;
     if(exp.out===act.out)
     begin
        act.display("TEST PASS");
        pass++;
        total++;
     end
     else
     begin
        $display("----------TEST FAIL----------");
        act.display("Actual Data");
        exp.display("Expected Data");
        fail++;
        total++;
        $finish;
     end
  end
endtask
function void coverage;
   $display("-----------Functional Coverage------------");
   $display("Coverage = %0.2f %%", cg.get_coverage);
   $display("Pass  = %0d",pass);
   $display("Fail  = %0d",fail);
   $display("Total = %0d",total);
endfunction
endclass
