                  *** DEEP_COPY***
class parent;
  
  int a;
  function void copy(parent p1); // parent handle creation 
    
    this.a=p1.a; // 
  endfunction
endclass

class child;
  int b;
  parent p2;
  function new();
    p2=new();
  endfunction
  
  
  function void copy(child c);
    this.b=c.b;
    this.p2.copy(c.p2); // key declaration
  endfunction
  
 
endclass

module tb();
  
  child c1,c2;
  
  initial begin
    c1=new();
    c2=new();
    
    c1.b=100;
    c1.p2.a=200;
    
    c2.copy(c1);// deep copy
    
    c2.b=5;
    c2.p2.a=500;
    
    $display("c1 b = %0d", c1.b);
    $display("c2 b = %0d", c2.b);

    $display("c1 a = %0d", c1.p2.a);
    $display("c2 a = %0d", c2.p2.a);
  end
endmodule
    
    

# KERNEL: c1 b = 100
# KERNEL: c2 b = 5
# KERNEL: c1 a = 200
# KERNEL: c2 a = 500
