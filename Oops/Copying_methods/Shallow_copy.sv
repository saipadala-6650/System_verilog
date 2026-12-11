//            *** Shallow copy***


  

// in the above code the handles of same class assigned each other ...it means when c1 handle is going to change...c2 will automatically change ...
// to overcome this problem we are go to shallow copy
  

class parent ;
  int data;
endclass

class child;
  int addr;
  parent p1=new();
endclass

module tb();
  
  child c1,c2;
  initial begin
  c1=new();
  //c2=c1;
    c2=new c1; // syntax of shallow copy
    c1.p1.data=200;
    
    c2.p1.data=100;
    $display("value of parent",c2.p1.data);
    $display("value of parent",c1.p1.data);
    
    c2.p1.data=20;
    $display("value of parent",c1.p1.data);
    
  end
endmodule

/*# KERNEL: value of parent        100
# KERNEL: value of parent        100
# KERNEL: value of parent         20*/


class pci;
  
  int data;
  function disp(string tag=" ");
    $display("%s the value of data=%0d", tag, data);
  endfunction
endclass

module tb();
  pci p1,p2;
  
  initial begin
    p1=new();
    p1.data=50;
    p1.disp("1st handle");
    p2=new p1;
    
    p2.data=100;
   p1.disp("1st handle");
    p2.disp("2nd handle");
    
  end
endmodule
/*# KERNEL: 1st handle the value of data=50
# KERNEL: 1st handle the value of data=50
# KERNEL: 2nd handle the value of data=100*/


// if c2=new c1 is created then no value is going to update then c1=c2 is same as handle copy

/*# KERNEL: value of parent         50
# KERNEL: value of parent         50
# KERNEL: value of parent         50*/


// ***nested class*** 

// THE Disadvantage of shallow copy is 


class parent ;
  int data=100;
  function void disp(string s);
    $display("%0s: value of data is %0d", s,data);
  endfunction
  
endclass


class child;
  int addr=20;
  
  parent p1;// handle creation for parent 
  
  function void disp(string s);
    $display("%0s: value of addr is %0d", s,addr);
  endfunction
  
endclass

module tb();
  
  child c1,c2;
  initial begin
    c1=new();
    c1.p1=new(); // object creation for parent or by using new() constructor we create object for parent in nested class
    c1.p1.disp("handle through handle c1 access parent");
  
    
   
    c1.disp("handle through handle c1 access addr ");
    c2=new c1; // object creation for c2 
     c2.p1.data=150;
    
   
    c2.p1.disp("handle");
    c1.p1.disp("handle");
    c1.p1.data=500;
    c2.p1.disp("handle");
    c1.p1.disp("handle");
    
    
  end
endmodule

/*# KERNEL: handle: value of data is 150
# KERNEL: handle: value of data is 150
# KERNEL: handle: value of data is 500
# KERNEL: handle: value of data is 500*/




  

  

  
