module demux1x2tb;
  reg s_tb,i_tb;
  wire [1:0]y_tb;
  
  demux1x2 dut(s_tb,i_tb,y_tb);
  
  initial
    begin
      {s_tb,i_tb}=0;
    end
  initial 
    begin
      s_tb=1'b0;
      i_tb=1'b0;
      #1;
      s_tb=1'b0;
      i_tb=1'b1;
      #1;
      s_tb=1'b1;
      i_tb=1'b0;
      #1;
      s_tb=1'b1;
      i_tb=1'b1;
      $monitor("value of y is ",y_tb);
    end
  
endmodule
