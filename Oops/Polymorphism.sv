                                  **Polymorphism**

In SystemVerilog, it means that we can use a superclass variable to hold subclass

objects and to reference the methods of those subclasses directly from the superclass variable. Appropriate subclass methods can be accessed from the superclass
variable, even though the compiler did not know – at compile time – what was going

to be loaded into it. So, polymorphism is the ability to have the same code act differently based on the type of the object that the superclass variable is holding.
To achieve this, functions and/or tasks in a base class are declared virtual so that
  
the extended class can override them (actually, that is not entirely true. You can
override a function even if it is not declared as virtual (as we have seen before). The
difference is whether you can access the overridden implementation from a base
class handle or a derived class handle.
  
So, we can say that polymorphism = inheritance + virtual methods + upcasting.

class parent;
  
  function void display();
    $display("Calling from parent");
  endfunction
endclass

class child extends parent;
  function void display();
    $display("Calling from child");
  endfunction
endclass

module tb();
  
  parent p1; // compile time
  child c1;  // compile time
  initial begin
    p1=new(); // run time 
    
    c1=new(); // run time
    p1=c1; // run time -->parent object act as child object 
    p1.display(); //  but it still decides at compile time 
  end
endmodule
    
//Calling from parent -->it is not a actual polymorphism


/*thats why we consider the keyword called "virtual"

virtual is like a lookup which refers the child class during compile time */


class parent;
  
  virtual function void display();  // it refers to child method 
    $display("Calling from parent");
  endfunction
endclass

class child extends parent;
  function void display();
    $display("Calling from child");
  endfunction
endclass

module tb();
  
  parent p1; // compile time
  child c1;  // compile time
  initial begin
   // p1=new(); // run time 
    
    c1=new(); // run time
    p1=c1; // run time -->parent object act as child object 
    p1.display(); //  but it still decides at compile time 
  end
endmodule

//Calling from child
