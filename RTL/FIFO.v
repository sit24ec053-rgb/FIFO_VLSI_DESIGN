// Code your design here
module FIFO(
  input wr_en,rd_en,clk,rst,
  input [7:0]data_in,
  output reg [7:0]data_out,
  output reg full,empty);
  reg [2:0]wr_ptr;
  reg [2:0]rd_ptr;
  reg [7:0] mem [0:7];
  integer i;
  always@(posedge clk)begin
    if(rst)
        begin
          for(i=0;i<7;i=i+1)
             mem[i]<=0;
        end  
    else if(wr_en && full==0)
      begin
        mem[wr_ptr]<=data_in;
        wr_ptr=wr_ptr+1'b1;
      end
    else if(rd_en && empty==0)begin
      data_out<=mem[rd_ptr];
      rd_ptr=rd_ptr+1'b1;
    end
  end
  assign full=((wr_ptr+1'b1)==rd_ptr)  ?1'b1:1'b0;
  assign empty=wr_ptr==rd_ptr;
endmodule

