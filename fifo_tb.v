module fifo_tb;

  reg clk, rst, wr_en, rd_en;
  reg [7:0] din;
  wire [7:0] dout;
  wire full, empty;

  fifo dut (
    .clk(clk),
    .rst(rst),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .din(din),
    .dout(dout),
    .full(full),
    .empty(empty)
  );

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, fifo_tb);

    clk = 0;
    rst = 1;
    wr_en = 0;
    rd_en = 0;
    din = 0;

    #20 rst = 0;

    // Write data
    wr_en = 1;
    din = 8'hAA; #10;
    din = 8'hBB; #10;
    wr_en = 0;

    // Read data
    rd_en = 1; #20;
    rd_en = 0;

    #50 $finish;
  end

  always #5 clk = ~clk;

endmodule