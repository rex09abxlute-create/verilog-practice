module mux4x1tb;
  reg [1:0]sel_tb;
  reg [3:0]i_tb;
  wire y_tb;
  integer i;
  
 mux4x1 m1(sel_tb,i_tb,y_tb);
  
  initial
    begin
      {sel_tb,i_tb}=0;
    end
  
  initial
    begin
      $dumpfile("dump.vcd");
      $dumpvars(0, mux4x1tb);
      for(i=0;i<64;i=i+1)
        begin
          #1;
          {sel_tb,i_tb}=i;
          
        end
      $monitor("value  of y_tb is %b ",y_tb);
    end
endmodule