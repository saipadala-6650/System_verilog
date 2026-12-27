     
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


// Code your testbench here
// or browse Examples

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
  

