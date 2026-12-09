//         ***static cast***
// syntax type '(expression or value or variable);

//--> it converts one data type to another data type
module tb;

	initial begin
      $display("data=%0d", int'("Hello World"));
end
endmodule
  
  output for only orld is data=1869769828
    because int as only 32 bits

//--> converting real to integer 


module tb;

	initial begin
    $display("data=%0.3f", int'(3.4 + 2 * 1.5));
end
endmodule

# KERNEL: data=6.000
