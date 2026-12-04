module union_example;

    typedef union {
        bit [31:0] word;
      bit [15:0] half;           // packed union 
      bit [7:0]  byte_data;     // Fatal Error: SLP_0069 testbench.sv (33): The members of packed union must be the same size.
    } data_type;

    data_type d;

    initial begin

        d.word = 32'h12345678;

        $display("Word = %h", d.word);
        $display("Half = %h", d.half);
        $display("Byte = %h", d.byte_data);

    end

endmodule

// unions are three types packed and unpacked and tagged union--> it is used for checking which member is assigning previously
