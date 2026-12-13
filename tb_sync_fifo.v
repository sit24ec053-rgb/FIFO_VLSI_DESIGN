
module tb_sync_fifo;

    parameter DATA_WIDTH = 8;
    parameter DEPTH      = 16;

    reg                   clk;
    reg                   rst;
    reg                   wr_en;
    reg                   rd_en;
    reg  [DATA_WIDTH-1:0] data_in;
    wire [DATA_WIDTH-1:0] data_out;
    wire                  full;
    wire                  empty;

    sync_fifo #(
        .DATA_WIDTH(DATA_WIDTH),
        .DEPTH(DEPTH)
    ) uut (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty)
    );

    always #5 clk = ~clk;

    integer i;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_sync_fifo);

        clk     = 0;
        rst     = 1;
        wr_en   = 0;
        rd_en   = 0;
        data_in = 0;

        #12 rst = 0;

        @(posedge clk);
        for (i = 1; i <= 4; i = i + 1) begin
            wr_en   <= 1'b1;
            data_in <= i * 8'd10;
            @(posedge clk);
        end
        wr_en <= 1'b0;

        #10;
        @(posedge clk);
        for (i = 1; i <= 4; i = i + 1) begin
            rd_en <= 1'b1;
            @(posedge clk);
        end
        rd_en <= 1'b0;

        #10;
        @(posedge clk);
        for (i = 0; i < DEPTH; i = i + 1) begin
            wr_en   <= 1'b1;
            data_in <= i + 8'd100;
            @(posedge clk);
        end
        wr_en <= 1'b0;
        #10;
        @(posedge clk);
        wr_en   <= 1'b1;
        rd_en   <= 1'b1;
        data_in <= 8'hAA;
        @(posedge clk);
        wr_en   <= 1'b0;
        rd_en   <= 1'b0;

        #30 $finish;
    end

endmodule
