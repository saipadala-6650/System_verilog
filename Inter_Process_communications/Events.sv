
events are static objects useful for synchronization between processes
  one operation is triggering(->) and another operation is waiting for the triggering(@)

            //  An Event is Triggered After Waiting for an Event Triggering 


module events_example();
  
  event done;
  
  task processA();
    #10;
    $display("Before event is triggering at t=%0t",$time);
    ->done;
    $display("After Event is Triggering at time t=%0t",$time);
  endtask
  task processB();
    $display("Event is waiting for Triggering at t=%0t",$time);
    @done;
   // wait(done.triggered);// same output as @ 
    $display("Event is Triggered at time t=%0t",$time);
  endtask
  
  initial begin
    fork
    processA();
    processB();
    join
  end
endmodule


// Event is waiting for Triggering at t=0
// Before event is triggering at t=10
// After Event is Triggering at time t=10
// Event is Triggered at time t=10










        // Event is Triggered Before Waiting for the Event Triggering

module events_example();
  
  event done;
  
  task processA();
    

    $display("Before event is triggering at t=%0t",$time);
    ->done;
    $display("After Event is Triggering at time t=%0t",$time);
  endtask
  task processB();
    #10;
    $display("Event is waiting for Triggering at t=%0t",$time);
    @done;// @ blocks the process until the event is Trigger  ...thats why we get 3 statements
     wait(done.triggered);// same output as @
    $display("Event is Triggered at time t=%0t",$time);
  endtask
  
  initial begin
    fork
    processA();
    processB();
    join
  end
endmodule


// Before event is triggering at t=10
// After Event is Triggering at time t=10
// Event is waiting for Triggering at t=10




      /*  Event is Triggered and at the same time event is waiting for event Trigger*/

// at this time no delays are given then race conditions are happened

module events_example();
  
  event done;
  
  task processA();
    

    $display("Before event is triggering at t=%0t",$time);
    ->done;
    $display("After Event is Triggering at time t=%0t",$time);
  endtask
  task processB();
    
    $display("Event is waiting for Triggering at t=%0t",$time);
   // @done;// @ blocks the process until the event is Trigger  ...thats why we get 3 statements
    wait(done.triggered);// to get the 4 statemets at case3 we use wait construct to avoid race conditions
    
    $display("Event is Triggered at time t=%0t",$time);
  endtask
  
  initial begin
    fork
    processA();
    processB();
    join
  end
endmodule


// // for @ ,3 statements are executed ,coz @ contains blocking nature till an event is triggered ....in above case 2 before and after triggering happens at the same time then after waiting for triggering takes 10ns ...it means we are waiting for triggering for 10ns but previously the before and after triggerings are happened at 0ns then we cant show the triggered event in between 0ns and 10ns ...this is we called blocking nature of @  

// // Before event is triggering at t=0
// // After Event is Triggering at time t=0
// // Event is waiting for Triggering at t=0


// // for wait() 4 statements are excecuted becoz it contains nonblocking...means unblocks the event triggered even it is at the same time of before after and waiting for triggering
// using wait(done.triggered)
// //Before event is triggering at t=0
// // After Event is Triggering at time t=0
// // Event is waiting for Triggering at t=0
// // Event is Triggered at time t=0





// //** Non-Blocking operator (->>) ....either we use @ or wait() it cannot block the event triggered even it is at same time or before time or after time

module events_example();
  
  event done;
  
  task processA();
    

    $display("Before event is triggering at t=%0t",$time);
    ->>done;
    $display("After Event is Triggering at time t=%0t",$time);
  endtask
  task processB();
    
    $display("Event is waiting for Triggering at t=%0t",$time);
    @done;// @ blocks the process until the event is Trigger  ...thats why we get 3 statements
    //wait(done.triggered);// to get the 4 statemets at case3 we use wait construct to avoid race conditions
    $display("Event is Triggered at time t=%0t",$time);
  endtask
  
  initial begin
    fork
    processA();
    processB();
    join
  end
endmodule


// Before event is triggering at t=0
// After Event is Triggering at time t=0
// Event is waiting for Triggering at t=0
// Event is Triggered at time t=0


    



    
    
