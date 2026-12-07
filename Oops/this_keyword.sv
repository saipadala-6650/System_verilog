// *** without this keyword***

class parent;
  int addr;
  function new(int addr);
  addr=addr;
  endfunction
endclass
module tb();
  
  parent p1;
 int addr;
  initial begin
    p1=new(100);
    
    $display("object property addr=%0d ",p1.addr);
   
  end
endmodule

output:- object property addr=0 


  // *** with this keyword***


class parent;
  int addr; // object property
  function new(int addr); // constructor argument
  this.addr=addr;
  endfunction
endclass
module tb();
  
  parent p1;
 int addr; // module variable
  initial begin
    p1=new(100);
    
    $display("object property addr=%0d ",p1.addr);
   
  end
endmodule

output:- object property addr=100 


// *** with this keyword***
class parent;
  int addr;                      // 1. Class property

  function new(int addr);        // 2. Constructor argument
    this.addr = addr;
    $display("Constructor argument addr = %0d", addr);
  endfunction
endclass

module tb;
  parent p1;
  int addr = 200;                // 3. Module variable

  initial begin
    p1 = new(100);

    $display("Object property addr = %0d", p1.addr);
    $display("Module variable addr = %0d", addr);
  end
endmodule

Constructor argument addr = 100
Object property addr = 100
Module variable addr = 200
