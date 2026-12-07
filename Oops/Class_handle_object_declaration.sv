
                 *** one class two handles and two objects***

class packet;
  int data;
  int addr;
  
  function void display(string tag="  " );
    
    $display("%0s stores data=%0d and addr=%0d", tag,data,addr);
    
  endfunction
endclass

module tb();
  
  packet p1;
  packet p2;
  
  initial begin
    
    p1=new();
    p2=new();
    
    p1.data=100;
    p1.addr=101;
    p1.display("obj1");
    
    p2.data=300;
    p2.addr=110;
    p2.display("obj2");
  end
endmodule

 # KERNEL: obj1 stores data=100 and addr=101
 # KERNEL: obj2 stores data=300 and addr=110


                         *** one class one object two handles***

class packet;
  int a;
  int b;
endclass

module tb();
  packet p1,p2;
  
  initial begin
    p1=new();
    p2=p1; // --->this is class assignment
    p1.a=10;
    p2.b=20;
    $display("a=%0d and b=%0d", p1.a,p2.b);
  end
endmodule

# KERNEL: a=10 and b=20



                         *** class in dynamic nature ***
class packet;
   int  data;
   int valid;
  
   function void display();
    $display("static values are data=%0d and valid=%0d", data,valid);
    
  endfunction
endclass

module tb();
  
  packet p1,p2;
  
  initial begin
    p1=new();
    p2=new();
    
    p1.data=20;
    p1.valid=20;
    p1.display();
    
   
    p2.display();
  end
endmodule

# KERNEL: static values are data=20 and valid=20
 # KERNEL: static values are data=0 and valid=0



                                     *** static member***


class packet;
  static int  data;
  static int valid;
  
  static function void display();
    $display("static values are data=%0d and valid=%0d", data,valid);
    
  endfunction
endclass

module tb();
  
  packet p1,p2;
  
  initial begin
    p1=new();
    p2=new();
    
    p1.data=20;
    p1.valid=20;
    p1.display();
    
   
    p2.display();
  end
endmodule
    
# KERNEL: static values are data=20 and valid=20
# KERNEL: static values are data=20 and valid=20


//Note:- normal member belongs to each object
--> static member belongs to the class and it shared across all the objects


                            
