`timescale 1ns / 1ps

module s2p_tb;


  logic clk = 0, rstn = 0;
  localparam CLK_PERIOD = 10;
  initial forever #(CLK_PERIOD / 2) clk <= ~clk;

  parameter N = 8;
  logic [N-1:0] par_data;
  logic ser_data = 0, ser_valid = 0, par_ready = 0;
  logic ser_ready, par_valid;


  s2p #(.N(N)) dut (.*);


  logic [N-1:0] test_byte = 8'b0000_1100;


  initial begin
    $dumpfile("dump.vcd");
    $dumpvars;


    @(posedge clk);
    #1;
    rstn <= 0;
    @(posedge clk);
    #1;
    rstn <= 1;


    @(posedge clk);
    #1;
    ser_data  <= 1;
    ser_valid <= 0;
    #(CLK_PERIOD * 2);


    par_ready <= 0;

    for (int i = 0; i < N; i++) begin
      @(posedge clk);
      #1;
      ser_data  <= test_byte[i];
      ser_valid <= 1;
    end
    @(posedge clk);
    #1;
    ser_valid <= 0;


    #(CLK_PERIOD * 3);


    @(posedge clk);
    #1;
    par_ready <= 1;
    #(CLK_PERIOD * 3);

    $finish();
  end

endmodule
