module s2p #(
    parameter N = 8
) (
    input  logic         clk,
    rstn,
    ser_data,
    ser_valid,
    par_ready,
    output logic         ser_ready,
    par_valid,
    output logic [N-1:0] par_data
);

  localparam N_BITS = $clog2(N);
  enum logic {
    RX = 0,
    TX = 1
  }
      next_state, state;
  logic [N_BITS-1:0] count;
  logic [     N-1:0] shift_reg;


  assign par_data  = shift_reg;
  assign ser_ready = (state == RX);
  assign par_valid = (state == TX);


  always_comb
    unique case (state)
      RX: next_state = (ser_valid && count == N - 1) ? TX : RX;
      TX: next_state = par_ready ? RX : TX;
    endcase


  always_ff @(posedge clk or negedge rstn) state <= !rstn ? RX : next_state;


  always_ff @(posedge clk or negedge rstn)
    if (!rstn) count <= '0;
    else
      unique case (state)
        RX:
        if (ser_valid) begin
          shift_reg <= {ser_data, shift_reg[N-1:1]};
          count     <= count + 1'd1;
        end
        TX: count <= '0;
      endcase

endmodule
