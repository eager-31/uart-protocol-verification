module uart_rx(
  input  logic       clk,
  input  logic       rst_n,
  input  logic       rx_line,
  output logic [7:0] data_out,
  output logic       rx_done
);

  typedef enum logic [2:0] {IDLE, START, DATA, STOP, VALID} state_t;
  state_t state, next_state;

  logic [2:0] bit_cnt;
  logic [7:0] data_reg;

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n)
      state <= IDLE;
    else
      state <= next_state;
  end

  always_comb begin
    next_state = state;
    case (state)
      IDLE   : next_state = (rx_line == 1'b0) ? START : IDLE;
      START  : next_state = DATA;
      DATA   : next_state = (bit_cnt == 3'd7) ? STOP : DATA;
      STOP   : next_state = VALID;
      VALID  : next_state = IDLE;
      default: next_state = IDLE;
    endcase
  end

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      bit_cnt   <= 0;
      data_reg  <= 0;
      rx_done   <= 0;
      data_out  <= 0;
    end else begin
      case (state)
        IDLE: begin
          rx_done <= 0;
          bit_cnt <= 0;
        end
        START: begin
          bit_cnt <= 0;
          data_reg[0] <= rx_line;
          bit_cnt <= 1;
        end
        DATA: begin
          data_reg <= {rx_line, data_reg[7:1]};
          bit_cnt  <= bit_cnt + 1'b1;
        end
        STOP: begin
          data_out <= data_reg;
        end
        VALID: begin
          rx_done <= 1;
        end
      endcase
    end
  end

endmodule
