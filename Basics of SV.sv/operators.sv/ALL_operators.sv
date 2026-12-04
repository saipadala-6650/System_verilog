     // ARITHMETIC_OPERATORS
module arithmatic_ex();
int a = 10;
int b = 3;

initial begin
    $display("%0d", a+b); // 13
    $display("%0d", a-b); // 7
    $display("%0d", a*b); // 30
    $display("%0d", a/b); // 3
    $display("%0d", a%b); // 1
    $display("%0d", a**b); // 1000
end
endmodule



         // RELATIONAL OPERATORS -->These operators compare two values.
int a = 10;
int b = 20;

initial begin
    $display("%b", a < b);  // 1
    $display("%b", a > b);  // 0
    $display("%b", a <= b); // 1
end

     // EQUALITY OPERATORS
Operator	  Name	                 Behavior
==  	Logical equality	       X/Z can make result unknown
!=	  Logical inequality	      X/Z can make result unknown
=== 	Case equality	Compares    X and Z as actual values
!==	  Case inequality	          Opposite of case equality

  module eq();

logic [1:0] a = 2'b1x;
logic [1:0] b = 2'b10;

initial begin

  $display("%b", a == b);//x
  $display("%b", a === b);//0

end
  endmodule

   // logical operators

  
  module log();
  logic a = 1'b1;
logic b = 1'b0;

initial begin
    $display("%b", a && b); // 0
    $display("%b", a || b); // 1
    $display("%b", !a);     // 0
end
  endmodule

  //Bitwise Operator

  logic [3:0] a = 4'b1010;
logic [3:0] b = 4'b1100;

initial begin
    $display("%b", a & b);  // 1000
    $display("%b", a | b);  // 1110
    $display("%b", a ^ b);  // 0110
    $display("%b", ~a);     // 0101
    $display("%b", a ~^ b); // 1001
end


  //Reduction operator-->Reduction operators reduce an entire vector to one bit.

  logic [3:0] a = 4'b1111;

initial begin
    $display("%b", &a); // 1
    $display("%b", |a); // 1
    $display("%b", ^a); // 0
end


  //shift operators 
  //logical shift
  logic [3:0] a = 4'b1010;

initial begin
    $display("%b", a << 1); // 0100
    $display("%b", a >> 1); // 0101
end

  //arithmetic ..> especially for signed bits
  logic signed [3:0] a = 4'b1010;

initial begin
    $display("%b", a >>> 1); // 1101
end

  //Assignment operators
| Operator |     |  Example|     | Equivalent |

| = |               a = b        |Direct assignment |
| += |              a += b          | a = a+b |
| -= |               a -= b         | a = a-b |
| *= |               a *= b         | a = a*b |
| /= |               a /= b         | a = a/b |
| %= |               a %= b         | a = a%b |
| &= |               a &= b         | a = a&b |
| |= |                a |= b        | a = a|b |
| ^= |                 a ^= b       | a = a^b |
| <<= |                a <<= 1     | a = a<<1 |
| >>= |               a >>= 1       | a = a>>1 |

  //membership operator-->inside checks whether a value belongs to a specified set or range.
  int a = 10;

initial begin
    if (a inside {[1:20]})
        $display("Inside range");
end


  ==?, !=?	Wildcard equality / inequality
-> in assertions	Implication operator

  //streaming operator

     module sv_operators_tb;

logic [3:0]A;
logic [3:0]B;

logic [3:0]c,d;

initial

begin
  A=4'b1101;
  B=4'b0001;
  c={>>{A}};//storing 
  d={<<{B}};    // rotating
end
initial
begin
$monitor("A=%0b B=%0b c=%0b d=%0b",A,B,c,d);
end
endmodule


A=1101 B=0001 c=1101 d=1000




module tb;

  byte arr[4];
  logic [31:0] data;

  initial begin
    arr = '{8'h11, 8'h22, 8'h33, 8'h44};

    data = {>>{arr}};

    $display("%h", data);
  end

endmodule

# KERNEL: 11223344



  
