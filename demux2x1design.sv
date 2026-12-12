module demux1x2(input s,i, output reg [1:0]y);
  always @(*)
    begin
      case(s)
        0: begin
          y[1]=0;
          y[0]=i;
        end
        1: begin
          y[1]=i;
          y[0]=0;
        end
        default: y=0;
      endcase
    end
endmodule