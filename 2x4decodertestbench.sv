module decoder2x4;
  reg [1:0]d_tb;
  wire [3:0]y_tb;
  decoder2x4(d_tb,y_tb);
  
  initial 
    begin
      {d_tb}=0;
    end
  initial 
    begin
      d_tb=2'b00;
      #1;
      d_tb=2'b01;
      #1;
      d_tb=2'b10;
      #1;
      d_tb=2'b11;
    end
endmodule