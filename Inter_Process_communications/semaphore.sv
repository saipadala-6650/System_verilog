
module sema_tb();
  
  bit [1:0]mem[1:0];
  int i, data;
  semaphore s1;
  
  initial
    begin
      s1=new(1);// create semaphore with key 1
      fork
        
        DMA_write();
        CPU_read();
      join
    end
  task DMA_write;
    s1.get(1);
      $display($time,"DMA gets a key from semaphore");
   
      
    for(i=0; i<4;i++) begin
      mem[i]=$urandom;
      $display($time,"DMA write[%0d]=%0d",i,mem[i]);
    end
    #5;
    s1.put(1);
    $display($time,"DMA puts the key into semaphore");
  endtask
  
  task CPU_read;
    #0; s1.get(1);
    $display($time,"CPU gets the key from semaphore");
   
        
    for(i=0; i<4;i++) begin
      data=mem[i];
      $display($time,"CPU read the  data[%0d]=%0d",i,data);
      
    end
  endtask
endmodule




0DMA gets a key from semaphore
# KERNEL:                    0DMA write[0]=1
# KERNEL:                    0DMA write[1]=1
# KERNEL:                    0DMA write[2]=0
# KERNEL:                    0DMA write[3]=0
# KERNEL:                    5DMA puts the key into semaphore
# KERNEL:                    5CPU gets the key from semaphore
# KERNEL:                    5CPU read the  data[0]=1
# KERNEL:                    5CPU read the  data[1]=1
# KERNEL:                    5CPU read the  data[2]=0
# KERNEL:                    5CPU read the  data[3]=0
