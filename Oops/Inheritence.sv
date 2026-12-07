class parent;
  int a;
  int b;
  
  function void disp();
    $display("Parent class a=%0d b=%0d", a,b);
  endfunction
endclass
class child extends parent;
  int c;
  function void disp();
    $display("Child class a=%0d b=%0d c=%0d", a,b,c);
    
  endfunction
endclass

module tb();
  
  parent p1;
  child c1;
  
  initial begin
    //p1=new();
    c1=new();
    
   
    c1.a=20;
    c1.c=30;
    
    
    
   // p1.disp();
    c1.disp();
  end
endmodule



# KERNEL: Child class a=20 b=0 c=30

in heritance the child class overrides parent class when they have same method ....
  to overcome the overrides problem we use a keyword " super.<fun_name>
and also no need to create separate memory a parent class when it comes to inheritance concepts ....
  because the child class object is enough with extention data 

                           //   *** Inheritance Concept*** 


class parent;
  int a;
  int b;
  
  function void disp();
    $display("Parent class a=%0d b=%0d", a,b);
  endfunction
endclass

class child extends parent;
  int c;
  function void disp();
    $display("Child class a=%0d b=%0d c=%0d", a,b,c);
    super.disp();  // overcome the oevrrides problem
  endfunction
endclass

module tb();
  
  parent p1;
  child c1;
  
  initial begin
    //p1=new();
    c1=new();
    
   
    c1.a=20;
    c1.c=30;
    
    
    
   // p1.disp();
    c1.disp();
  end
endmodule
  
# KERNEL: Child class a=20 b=0 c=30
# KERNEL: Parent class a=20 b=0


  
  
