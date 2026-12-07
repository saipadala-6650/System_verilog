//              ***Encapsulation***




/* the technique to hide the data properties and use when availale through methods is called encapsulation*/

/*and it is the process of protecting an object internal data from uncontrolled modification*/

/* Generally we use extend keyword to access the data of parent class without any permissions of the user....sometimes the user dont want to give some data properties or methods within the class to the outside the classs or child class....for the we come with privacy security for the data by using these encapsulation ......

these are three types
1) public:- accessible from anywhere to anywhere (normal)
2) Local:-  accessible within the class not from outside the classes
3) Protected:- accessible within the class and its child classes

*/

//   *** Local properties and methods***

class packet;
  local int data;
  local int addr;
  local function void disp();
    $display("Local data only");
  endfunction
endclass
module tb();
  packet p1;
  initial
   
    begin
      p1=new();
      repeat(5) begin
      p1.disp();
      end
    end
  
 endmodule

/*ALIB: Library "work" attached.
work = ./work/work.lib
ERROR VCP5248 "Cannot access local/protected member ""p1.disp"" from this scope." "testbench.sv" 246  15
FAILURE "Compile failure 1 Errors 0 Warnings  Analysis time: 0[s]."
Exit code expected: 0, received: 255*/



// *** local properties and public method

class packet;
  local int data;
  local int addr;
   function void disp();
    $display("Local data only");
  endfunction
endclass
module tb();
  packet p1;
  initial
   
    begin
      p1=new();
      repeat(5) begin
      p1.disp();
      end
    end
  
endmodule


/*# KERNEL: Local data only
# KERNEL: Local data only
# KERNEL: Local data only
# KERNEL: Local data only
# KERNEL: Local data only*/


//    *** protected properties and public method

class packet;
  protected int data;
  protected int addr;
   function void disp();
     $display("Protected data=%0d and addr=%0b", data,addr);
  endfunction
endclass
module tb();
  packet p1;
  initial
   
    begin
      p1=new();
      p1.data=20;
      p1.addr=001;
      repeat(5) begin
      p1.disp();
      end
    end
  
endmodule

/*work = ./work/work.lib
ERROR VCP5248 "Cannot access local/protected member ""p1.data"" from this scope." "testbench.sv" 313  14
ERROR VCP5248 "Cannot access local/protected member ""p1.addr"" from this scope." "testbench.sv" 314  14*/

// protected accessible within its class and child class only 

class packet;
  protected int data=20;
  protected int addr=010;
   function void disp();
     $display("Protected data=%0d and addr=%0b", data,addr);
  endfunction
endclass

class child extends packet;
  
  function disp2();
     $display("Protected data=%0d and addr=%0b", data,addr);
  endfunction
endclass
   
  
module tb();
  packet p1;// error occurs
  child c1;
  initial
   
    begin
      c1=new();
     // c1.data=20; // not accessed 
     // c1.addr=001; // not accessed 
      repeat(5) begin
      c1.disp2();
      end
    end
  
endmodule

/*# KERNEL: ASDB file was created in location /home/runner/dataset.asdb
# KERNEL: Protected data=20 and addr=010
# KERNEL: Protected data=20 and addr=010
# KERNEL: Protected data=20 and addr=010
# KERNEL: Protected data=20 and addr=010
# KERNEL: Protected data=20 and addr=010*/
