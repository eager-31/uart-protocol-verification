module uart_tx (
  input  logic       clk,
  input  logic       rst_n,
  input  logic [7:0] data_in,
  input  logic       tx_start,
  output logic       tx_line,
  output logic       tx_done
);

  typedef enum logic [2:0] {IDLE, START, DATA, STOP, DONE} state_t;
  state_t state, next_state;

  logic [2:0] bit_cnt;
  logic [7:0] data_reg;

   always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      state     <= IDLE;
      tx_line   <= 1;   
      tx_done   <= 0;
      bit_cnt   <= 0;
      data_reg  <= 0;
    end else begin
      state <= next_state;

      case (state)
        IDLE: begin
          tx_line <= 1;
          tx_done <= 0;
          if (tx_start)
            data_reg <= data_in;
        end

        START: begin
          tx_line <= 0;  
        end

        DATA: begin
          tx_line <= data_reg[bit_cnt];
          if (bit_cnt < 7)
            bit_cnt <= bit_cnt + 1;
          else
            bit_cnt <= 0;
        end

        STOP: begin
          tx_line <= 1; 
        end

        DONE: begin
          tx_done <= 1; 
        end
      endcase
    end
  end

  always_comb begin
    next_state = state;
    case (state)
      IDLE:   if (tx_start) next_state = START;
      START:  next_state = DATA;
      DATA:   if (bit_cnt == 3'd7) next_state = STOP;
      STOP:   next_state = DONE;
      DONE:   next_state = IDLE;
      default: next_state = IDLE;
    endcase
  end

endmodule
