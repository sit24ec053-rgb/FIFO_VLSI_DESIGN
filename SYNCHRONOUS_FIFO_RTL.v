// Code your design here
module sync_fifo #(
  parameter DATA_WIDTH=8,
  parameter DEPTH=16)(
  input wire clk,rst,
  input wire wr_en,rd_en,
  input wire [DATA_WIDTH-1:0] data_in,
  output reg [DATA_WIDTH-1:0] data_out,
  output wire full,empty);
  
  localparam ADDR_WIDTH=$clog2(DEPTH);
  
  reg [DATA_WIDTH-1:0] MEM [0:DEPTH-1];
  
  reg [ADDR_WIDTH-1:0] wr_ptr;
  reg [ADDR_WIDTH-1:0] rd_ptr;
  reg [ADDR_WIDTH:0] count;
  
  assign empty=(count==0);
  assign full=(count==DEPTH);
  
  wire valid_wr=wr_en && !full;
  wire valid_rd=rd_en && !empty;
  
  always@(posedge clk)begin
    if(rst)begin
      wr_ptr<=0;
    end
    else if(valid_wr)begin
      MEM[wr_ptr]<=data_in;
      wr_ptr<=wr_ptr+1'b1;
    end
  end
  
  always@(posedge clk)begin
    if(rst)begin
      rd_ptr<=0;
    data_out<=0;
    end
    else if(valid_rd)begin
      data_out<=MEM[rd_ptr];
      rd_ptr<=rd_ptr+1'b1;
    end
  end
  
  always@(posedge clk)begin
    
    if(rst)begin
      count<=0;
    end
    else
      begin
        case({valid_wr,valid_rd})
          2'b10: count<=count+1'b1;
          2'b01: count<=count-1'b1;
          2'b11: count<=count;
          default: count<=count;
          endcase
        end
          end
          endmodule
          
          
          
        
  
