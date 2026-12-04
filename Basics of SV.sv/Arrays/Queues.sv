module tb;

    int q[$];

    initial begin
      
      q='{1,2};
      foreach(q[i])
        
      

        $display("%p", q);

    end

endmodule


 '{1, 2}
# KERNEL: '{1, 2}



module queue_example;

    int q[$];

    initial begin
      
        q.push_back(10);
        q.push_back(20);
        q.push_back(30);

        $display("Queue = %p", q);

        q.push_front(5);

        $display("Queue = %p", q);

       // q.pop_back();
         q.insert(2,100);
        $display("Queue = %p", q);
      q.delete(0);
      $display("Queue = %p", q);
    end

endmodule


 Queue = '{10, 20, 30}
# KERNEL: Queue = '{5, 10, 20, 30}
# KERNEL: Queue = '{5, 10, 100, 20, 30}
# KERNEL: Queue = '{10, 100, 20, 30}
