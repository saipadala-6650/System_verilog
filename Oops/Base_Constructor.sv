/     *** Base constructor Concept***

/*Generally we want to create a class and handle and object ....in class properties the values assigned 0 when we create object like p1=new();....
and in this time we are going to assigned properties values like p1.addr=10 and p1.data=20and so on....
for changing property values we again create one more object using handle p2 and then agian assign the values ......
  base constructor comes where in this situation to initialize the objects directly implicit and execute the constructor.....*/
    
    A constructor can be local or protected, but never virtual or static

class packet;
  int addr;
  int data;
  
  function new(int a,int b);
    addr=a;
    data=b;
  endfunction
endclass

module tb();
  packet p1;
  initial begin
    p1=new(100,200);
   
    $display("addr=%0d and data=%0d", p1.addr,p1.data);
  end
endmodule

# KERNEL: addr=100 and data=200


                  //   ***chain_Constructor***

/*the constructor is touches the inherited concept where the keyword 
  super.new() is used to initialize the parent class in child class */


class parent;
  int a;
  function new(int data);
    a=data;
    $display("parent class executed");
  endfunction
endclass

class child extends parent;
  int b;
  //int data;
  function new(int addr);
    super.new(addr);
    b=addr;
 
    $display("child extends executed");
  endfunction
endclass

module tb();
  
  parent p1;
  child c1;
  
  initial begin
    p1=new(50);
    c1=new(100);
    
    $display("a=%0d and b=%0d",c1.a,c1.b);
  end
endmodule


# KERNEL: a=100 and b=100

tutorial code for super.new()  
  the coding synatx is different....

   module class_TOP( );
 class base;
 logic [31:0] data;
 function new(logic [31:0] dataIn);
 data = dataIn;
 $display($stime,,, "new( ) from BASE Class: data=%h",
 data);
 endfunction
 endclass : base
 class ext extends base;
 function new (logic [31:0] dataExt);
 super.new(dataExt); //MUST call super.new
 //MUST be the first statement
 //pass dataExt to the base class constructor
 $display($stime,,, "super.new from Extended class");
 endfunction
 endclass: ext
 base base1;
 ext ext1;
 logic [31:0] data;
 initial begin;
 data = 'hf0f0_f0f0;
 ext1 = new(data);
 end
 initial #10 $finish(2);
endmodule

L: ASDB file was created in location /home/runner/dataset.asdb
# KERNEL:          0  new( ) from BASE Class: data=f0f0f0f0
# KERNEL:          0  super.new from Extended class
# RUNTIME: Info: RUNTIME_0068 testbench.sv (462): $finish called.
# RUNTIME: Info: RUNTIME_0069 CPU time - 0.00s system + 0.00s user = 0.00s
