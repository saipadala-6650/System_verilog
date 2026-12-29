     
module full_adder(input logic  a,b,cin,
                  output logic sum,cout);
  
  assign sum=a^b^cin;
  
  assign cout=(a&b)|(b&cin)|(cin&a);
endmodule


interface intff;   // it is an block which is used to communicate between the DUT and Driver and monitor over bulky signals for easy verification
  logic a;
  logic b;
  logic cin;
  logic sum;
  logic cout;
  
  modport dut(input a,b,cin,output sum,cout); // to visible in customized view of signals that who can read and who can write the signals and access the direction
endinterface


// Full adder verification using only Interface ....here how interface can work in between the dut and test bench top by generating stimulus using for loop

interface intff;
  logic a;
  logic b;
  logic cin;
  logic sum;
  logic cout;
  
  modport dut(input a,b,cin,output sum,cout);
endinterface



module top();
  intff intf();
  
   full_adder dut(
    .a(intf.a),
    .b(intf.b),
    .cin(intf.cin),
    .sum(intf.sum),
    .cout(intf.cout)
  );
integer i;
  
  initial 
    begin
      for( i=0;i<8;i=i+1)
      begin
        #1;
      
      {intf.a,intf.b,intf.cin}=i;
      
      end

    end
  initial
   
    $monitor($time , " a=%0b||b=%0b||cin=%0b||Sum=%0b||cout=%0b", intf.a,intf.b,intf.cin, intf.sum,intf.cout);
  initial begin
    $dumpfile("top.vcd");
    $dumpvars();
  end
  
endmodule


# KERNEL:                    0 a=x||b=x||cin=x||Sum=x||cout=x
# KERNEL:                    1 a=0||b=0||cin=0||Sum=0||cout=0
# KERNEL:                    2 a=0||b=0||cin=1||Sum=1||cout=0
# KERNEL:                    3 a=0||b=1||cin=0||Sum=1||cout=0
# KERNEL:                    4 a=0||b=1||cin=1||Sum=0||cout=1
# KERNEL:                    5 a=1||b=0||cin=0||Sum=1||cout=0
# KERNEL:                    6 a=1||b=0||cin=1||Sum=0||cout=1
# KERNEL:                    7 a=1||b=1||cin=0||Sum=0||cout=1
# KERNEL:                    8 a=1||b=1||cin=1||Sum=1||cout=1



// here transaction is class based data structure that encapsulate or co-ordinate all the related inputs and outputs representing into a single unit 


class transaction;
  rand bit a; // rand is used to generate random stimulus
  rand bit b;
  rand bit cin;
  bit sum;  // for output dont use rand ...because it is get by the dut behavior 
  bit cout;
endclass

class generator;
  transaction trans; // transaction handle 
  
  task run();
       repeat(8) begin // repeat 8 times for the stimulus 
      
            trans=new(); // for every new stimulus we require separate trans object
      
         if(!trans.randomize())   // !--> when we talk about failures 
        $display("Randomization Failed");
      else
        $display(" a=%0b||b=%0b||cin=%0b", trans.a,trans.b,trans.cin);
    end
  endtask
endclass


module top;

  generator gen;

  initial begin
    gen = new();
    gen.run();
    $finish;
  end

endmodule


 a=0||b=0||cin=1
 a=0||b=0||cin=0
 a=1||b=0||cin=1
 a=0||b=0||cin=1
 a=0||b=0||cin=1
 a=0||b=0||cin=0
 a=0||b=1||cin=1
 a=0||b=0||cin=0



// data transfer from gen to drv through mailbox

interface intff;
  logic a;
  logic b;
  logic cin;
  logic sum;
  logic cout;
  
  modport mod(input a,b,cin,output sum,cout); // monitor perspective
  modport tb(input sum,cout, output a,b,cin); //driver perspective
endinterface

class transaction;
  rand bit a;
  rand bit b;
  rand bit cin;
  bit sum;
  bit cout;
endclass

class generator;
  transaction trans; 
  
  mailbox #(transaction) gen2drv;
     //- #(transaction) – Specifies that this mailbox can transfer only transaction objects (type parameter).
     //- gen2drv – Handle name that refers to a mailbox object.
  
     function new(mailbox #(transaction) mbx);  
    gen2drv=mbx;
  endfunction
  
  
  task run();
    repeat(8) begin
      
      trans=new();
      
      if(!trans.randomize())
        $display("Randomization Failed");
      else begin
        gen2drv.put(trans);
        
      $display("Transaction sent to mailbox");
    end
    end
  endtask
endclass

class driver;
  virtual intff.tb vif;
  transaction trans;
  mailbox #(transaction) gen2drv;
 function new(mailbox #(transaction) mbx,
             virtual intff.tb vif);
  this.gen2drv = mbx;
  this.vif = vif;
endfunction
  
  task run();
    repeat(8) begin
    gen2drv.get(trans);
    vif.a=trans.a;  // drive the transactions into interface
    vif.b=trans.b;  
    vif.cin=trans.cin;
      #1;
    end
  endtask
endclass

  
  


module top;
  intff intf();
 mailbox #(transaction) mbx;
  
  generator gen;
  driver drv;
  
  full_adder dut(intf.a,intf.b,intf.cin,intf.sum,intf.cout);
  

    initial begin

    mbx = new();

    gen = new(mbx);
    drv = new(mbx, intf);

    fork
      gen.run();
      drv.run();
    join

    $finish;

  end

endmodule
  
 
  
Transaction sent to mailbox
Transaction sent to mailbox
Transaction sent to mailbox
Transaction sent to mailbox
Transaction sent to mailbox
Transaction sent to mailbox
Transaction sent to mailbox
Transaction sent to mailbox


// ----------------------------------------------------------------------------------------------------------------------------
//                  Complete Test Bench              
//-----------------------------------------------------------------------------------------------------------------------------



// Code your testbench here
// or browse Examples

interface intff;
  logic a;
  logic b;
  logic cin;
  logic sum;
  logic cout;
  
  modport mod(input a,b,cin,output sum,cout);
  modport tb(input sum,cout, output a,b,cin); //driver perspective
endinterface

class transaction;
  rand bit a;
  rand bit b;
  rand bit cin;
  bit sum;
  bit cout;
endclass

class generator;
  transaction trans;
  
  mailbox #(transaction) gen2drv;
  
  function new(mailbox #(transaction) mbx);
    gen2drv=mbx;
  endfunction
  
  
  task run();
    repeat(8) begin
      
      trans=new();
      
      if(!trans.randomize())
        $display("Randomization Failed");
      else begin
        gen2drv.put(trans);
        
      $display("Transaction sent to mailbox");
    end
    end
  endtask
endclass

class driver;
  virtual intff.tb vif;
  transaction trans;
  mailbox #(transaction) gen2drv;
 function new(mailbox #(transaction) mbx,
             virtual intff.tb vif);
  this.gen2drv = mbx;
  this.vif = vif;
endfunction
  
  task run();
    #1;   //---> wait for driver and dut  without the test cases will be failed
    repeat(8) begin
    gen2drv.get(trans);
    vif.a=trans.a;
    vif.b=trans.b;
    vif.cin=trans.cin;
      #1;
    end
  endtask
endclass

class monitor;
  virtual intff.tb vif;
  transaction trans;
  mailbox #(transaction) mon2scb;
  
  function new(mailbox #(transaction) mbx2, virtual intff.tb vif);
    this.mon2scb=mbx2;
    this.vif=vif;
  endfunction
  
  task run();
    repeat(8) begin
    trans =new();
   // mon2scb=new(trans);
    trans.a=vif.a;
    trans.b=vif.b;
    trans.cin=vif.cin;
        trans.sum  = vif.sum;
      trans.cout = vif.cout;
      
       mon2scb.put(trans);
      $display("a=%0b| b=%0b| cin=%0b| sum=%0b |cout=%0b", trans.a,trans.b,trans.cin,trans.sum,trans.cout);
      #2;
    end
  endtask
endclass
    
 
class scoreboard;
  transaction trans;
  mailbox #(transaction) mon2scb;
  
  bit exp_sum;
  bit exp_cout;
  
  function new(mailbox #(transaction) mbx);
    this.mon2scb=mbx;
  endfunction
  
  task run();
    repeat(8)
      
      begin
        mon2scb.get(trans);
        exp_sum=trans.a^trans.b^trans.cin;
        exp_cout=(trans.a&trans.b)|(trans.b&trans.cin)|(trans.a&trans.cin);
        
        if((exp_sum==trans.sum)&&(exp_cout==trans.cout))
          $display("Test passed");
        else
          $display("test failed");
      end
  endtask
endclass


class environment;
  transaction trans;
  generator gen;
  driver drv;
  monitor mon;
  scoreboard scb;
  mailbox #(transaction) gen2drv;
mailbox #(transaction) mon2scb;
  virtual intff.tb vif;
  
  
  function new(mailbox #(transaction) mbx,mailbox #(transaction) mbx2, virtual intff.tb vif);
    this.gen2drv=mbx;
    this.mon2scb=mbx2;
    this.vif=vif;
  endfunction
  
  task run();
    
     gen = new(gen2drv);
drv = new(gen2drv, vif);
mon = new(mon2scb, vif);
scb = new(mon2scb);
      
      fork 
        gen.run();
        drv.run();
        mon.run();
        scb.run();
      join
  
  endtask
endclass
    
      
  
  


module top;

  intff intf();

  full_adder dut(
    intf.a, intf.b, intf.cin,
    intf.sum, intf.cout
  );

  environment env;
  mailbox #(transaction) mbx;
  mailbox #(transaction) mbx2;
  

  initial begin
    mbx = new();
    mbx2 = new();
    env = new(mbx,mbx2,intf);
    env.run();
    $finish;
  end

endmodule
  
 
  

      
  

Transaction sent to mailbox
Transaction sent to mailbox
Transaction sent to mailbox
Transaction sent to mailbox
Transaction sent to mailbox
Transaction sent to mailbox
Transaction sent to mailbox
Transaction sent to mailbox

a=0| b=0| cin=0| sum=0 |cout=0
Test passed
a=1| b=1| cin=0| sum=0 |cout=1
Test passed
a=1| b=0| cin=0| sum=1 |cout=0
Test passed
a=1| b=0| cin=0| sum=1 |cout=0
Test passed
a=1| b=1| cin=0| sum=0 |cout=1
Test passed
a=1| b=1| cin=0| sum=0 |cout=1
Test passed
a=1| b=1| cin=0| sum=0 |cout=1
Test passed
a=1| b=1| cin=0| sum=0 |cout=1
Test passed




  

