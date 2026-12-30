module RFID_access_controller_tb;
    reg clk;
    reg reset;
    reg tag_valid;
    reg [7:0] tag_id;
    wire unlock;
    wire denied;
  RFID_access_controller dut (clk,reset,tag_valid,tag_id,unlock,denied);
    initial 
     begin
     clk=0;
    forever #5 clk = ~clk;
    end
    initial
    begin
        clk = 0;
        reset = 1;
        tag_valid = 0;
        tag_id = 8'h00;
        #10;
        reset = 0;
        #10;
        tag_id = 8'hA5;
        tag_valid = 1;
        #10;
        tag_valid = 0;
        #30;
        tag_id = 8'hAA;
        tag_valid = 1;
        #10;
        tag_valid = 0;
        #30;
        $finish;
    end
    initial
    begin
        $monitor("Time=%0t | ID=%h | Unlock=%b | Denied=%b",
                 $time, tag_id, unlock, denied);
    end
endmodule
