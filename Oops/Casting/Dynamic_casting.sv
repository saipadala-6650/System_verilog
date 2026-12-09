//              *** casting ***
//          *** Dynamic casting*** 
// syntax $cast(destination,source);

class parent;
  
  virtual function void disp();
    $display("parent class ");
  endfunction
endclass
class child extends parent;
  
  function void disp();
    $display(" child class");
  endfunction
endclass

module tb();
  
  parent p1;
  child c1,c2;
  initial begin
    c1=new();
     p1=c1;//-> here parent class act as childclass using virtual
   c2=p1; // -> but here the child object again try to access the parent handle which is already act as child object...so it shows run time error
    
    p1.disp();
  end
endmodule

/*work = ./work/work.lib
ERROR VCP2852 "Incompatible types at assignment: .c2<child> <- p1<parent>." "testbench.sv" 663  7
FAILURE "Compile failure 1 Errors 0 Warnings  Analysis time: 0[s]."
*/

/*in order to overcome the error we use casting ......
casting is two types dynamic and static 
dyanmic:--> it check type of source and destination ...it use during runtime
static:---> it doesnt check type of source and destination
-->it is at compile time and it converts one data type to other datatype*/



class parent;
  
  virtual function void disp();
    $display("parent class ");
  endfunction
endclass
class child extends parent;
  
  function void disp();
    $display(" child class");
  endfunction
endclass

module tb();
  
  parent p1;
  child c1,c2;
  initial begin
    c1=new();
    p1=c1;
    //c2=p1;
    $cast(c2,p1); //c2->destination,,p1-->source
    // here converting one type to other type
    p1.disp();
  end
endmodule

// /*# KERNEL:  child class

class parent;
  
  typedef enum { PENNY=1, FIVECENTS=5, DIME=10, QUARTER=25, DOLLAR=100 } cents;
  cents my_cents;
endclass
module tb();
  
  parent p1;
  initial
    begin
      repeat(5) begin
    p1=new();
        if( $cast(p1.my_cents,5+10-5))// here using cast 5+10-5 is valid ...it calcuate and conert source to destination ...
  // without cast like p1.mycents =5+10-5 is error
          begin
       $display("my_cents %s", p1.my_cents.name());
    end
    else begin
         $display("cast is fail");
       end
      end
  end
endmodule
       
# KERNEL: my_cents DIME
# KERNEL: my_cents DIME
# KERNEL: my_cents DIME
# KERNEL: my_cents DIME
# KERNEL: my_cents DIME   
