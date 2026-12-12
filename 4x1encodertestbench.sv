module encodertb;
  reg [3:0]d_tb;
  wire [1:0]q_tb;
  
  encoder e1(d_tb,q_tb);
  
  initial 
    begin
      {d_tb}=0;
    end
  initial
    begin
      d_tb=4'b0001;
      #1;
      d_tb=4'b0010;
      #1;
      d_tb=4'b0100;
      #1;
      d_tb=4'b1000;
    end
endmodule