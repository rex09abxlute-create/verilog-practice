module  mux2x1testbench;
  reg s_tb;
  reg [1:0]i_tb;
  wire y_tb;
  reg [3:0]m;
  
  mux2x1 m1(s_tb,i_tb,y_tb);
  
  initial
    begin
      {s_tb,i_tb}=0;
    end
  
  initial 
    begin 
      $dumpfile("dump.vcd");          // these two for showing waveforms
    $dumpvars(0, mux2x1testbench);  
      for (m=0;m<8;m=m+1)
        begin 
         
          {s_tb,i_tb}=m;
           #1;
        end
      
       
      $monitor("value of y is %b",y_tb);
    end 
endmodule

  
